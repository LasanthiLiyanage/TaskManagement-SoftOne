using TaskManagementApplication.DTOs;
using TaskManagementApplication.Models;

namespace TaskManagementApplication.Services;

public interface IAuthService
{
    Task<User?> ValidateCredentialsAsync(string username, string password);
    Task<User> RegisterAsync(RegisterDto dto);
    Task<bool> UsernameExistsAsync(string username);
}