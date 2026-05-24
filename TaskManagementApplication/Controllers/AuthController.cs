using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using TaskManagementApplication.DTOs;
using TaskManagementApplication.Services;

namespace TaskManagementApplication.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase
{
    private readonly IAuthService _auth;

    public AuthController(IAuthService auth) => _auth = auth;
    
    [HttpPost("login")]
    [AllowAnonymous]
    public async Task<ActionResult<UserDto>> Login([FromBody] LoginDto dto)
    {
        var user = await _auth.ValidateCredentialsAsync(dto.Username, dto.Password);
        if (user is null)
            return Unauthorized(new { message = "Invalid username or password." });

        return Ok(new UserDto { Id = user.Id, Username = user.Username });
    }

    [HttpPost("register")]
    [AllowAnonymous]
    public async Task<ActionResult<UserDto>> Register([FromBody] RegisterDto dto)
    {
        if (await _auth.UsernameExistsAsync(dto.Username))
            return Conflict(new { message = "Username already exists." });

        var user = await _auth.RegisterAsync(dto);
        return CreatedAtAction(nameof(Login), new UserDto { Id = user.Id, Username = user.Username });
    }
}