using Microsoft.EntityFrameworkCore;
using TaskManagementApplication.Data;
using TaskManagementApplication.DTOs;
using TaskManagementApplication.Models;

namespace TaskManagementApplication.Services;

public class TaskService : ITaskService
{
    private readonly AppDbContext _db;

    public TaskService(AppDbContext db) => _db = db;

    public async Task<IEnumerable<TaskDto>> GetForUserAsync(int userId, TaskQuery query)
    {
        IQueryable<TaskItem> q = _db.Tasks.AsNoTracking().Where(t => t.UserId == userId);

        if (query.IsCompleted.HasValue)
            q = q.Where(t => t.IsCompleted == query.IsCompleted.Value);

        if (query.Priority.HasValue)
            q = q.Where(t => t.Priority == query.Priority.Value);

        if (!string.IsNullOrWhiteSpace(query.Search))
        {
            var s = query.Search.Trim();
            q = q.Where(t => t.Title.Contains(s) || (t.Description != null && t.Description.Contains(s)));
        }

        q = (query.SortBy?.ToLowerInvariant()) switch
        {
            "title" => query.Descending ? q.OrderByDescending(t => t.Title) : q.OrderBy(t => t.Title),
            "priority" => query.Descending ? q.OrderByDescending(t => t.Priority) : q.OrderBy(t => t.Priority),
            "duedate" => query.Descending ? q.OrderByDescending(t => t.DueDate) : q.OrderBy(t => t.DueDate),
            _ => query.Descending ? q.OrderByDescending(t => t.CreatedAt) : q.OrderByDescending(t => t.CreatedAt)
        };

        return await q.Select(t => ToDto(t)).ToListAsync();
    }

    public async Task<TaskDto?> GetByIdAsync(int userId, int taskId)
    {
        var task = await _db.Tasks.AsNoTracking().FirstOrDefaultAsync(t => t.Id == taskId && t.UserId == userId);
        return task is null ? null : ToDto(task);
    }

    public async Task<TaskDto> CreateAsync(int userId, CreateTaskDto dto)
    {
        var task = new TaskItem
        {
            Title = dto.Title.Trim(),
            Description = dto.Description?.Trim(),
            Priority = dto.Priority,
            DueDate = dto.DueDate,
            UserId = userId,
            CreatedAt = DateTime.UtcNow,
            UpdatedAt = DateTime.UtcNow
        };
        _db.Tasks.Add(task);
        await _db.SaveChangesAsync();
        return ToDto(task);
    }

    public async Task<TaskDto?> UpdateAsync(int userId, int taskId, UpdateTaskDto dto)
    {
        var task = await _db.Tasks.FirstOrDefaultAsync(t => t.Id == taskId && t.UserId == userId);
        if (task is null) return null;

        task.Title = dto.Title.Trim();
        task.Description = dto.Description?.Trim();
        task.IsCompleted = dto.IsCompleted;
        task.Priority = dto.Priority;
        task.DueDate = dto.DueDate;
        task.UpdatedAt = DateTime.UtcNow;

        await _db.SaveChangesAsync();
        return ToDto(task);
    }

    public async Task<bool> DeleteAsync(int userId, int taskId)
    {
        var task = await _db.Tasks.FirstOrDefaultAsync(t => t.Id == taskId && t.UserId == userId);
        if (task is null) return false;

        _db.Tasks.Remove(task);
        await _db.SaveChangesAsync();
        return true;
    }

    private static TaskDto ToDto(TaskItem t) => new()
    {
        Id = t.Id,
        Title = t.Title,
        Description = t.Description,
        IsCompleted = t.IsCompleted,
        Priority = t.Priority,
        DueDate = t.DueDate,
        CreatedAt = t.CreatedAt,
        UpdatedAt = t.UpdatedAt
    };
}