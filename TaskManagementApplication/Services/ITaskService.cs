using TaskManagementApplication.DTOs;
using TaskManagementApplication.Models;

namespace TaskManagementApplication.Services;

public record TaskQuery(
    bool? IsCompleted = null,
    Priority? Priority = null,
    string? Search = null,
    string? SortBy = null,   // "title" | "priority" | "duedate" | "createdat"
    bool Descending = false
);

public interface ITaskService
{
    Task<IEnumerable<TaskDto>> GetForUserAsync(int userId, TaskQuery query);
    Task<TaskDto?> GetByIdAsync(int userId, int taskId);
    Task<TaskDto> CreateAsync(int userId, CreateTaskDto dto);
    Task<TaskDto?> UpdateAsync(int userId, int taskId, UpdateTaskDto dto);
    Task<bool> DeleteAsync(int userId, int taskId);
}