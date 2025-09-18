using Microsoft.EntityFrameworkCore;
using OKRManagementSystem.Data;
using OKRManagementSystem.Models;
using OKRManagementSystem.Repositories.Interfaces;

namespace OKRManagementSystem.Repositories
{
    public class UserRepository : IUserRepository
    {
        private readonly ApplicationDbContext _context;

        public UserRepository(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<User>> GetAllUsersAsync()
        {
            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .Where(u => u.IsActive) // Only show active users
                .OrderByDescending(u => u.CreatedAt)
                .ToListAsync();
        }

        public async Task<User?> GetUserByIdAsync(int id, bool includeInactive = false)
{
    IQueryable<User> query = _context.Users
        .Include(u => u.Department)
        .Include(u => u.Designation);

    if (!includeInactive)
    {
        query = query.Where(u => u.IsActive);
    }

    return await query.FirstOrDefaultAsync(u => u.UserId == id);
}


        public async Task<User?> GetUserByEmailAsync(string email)
        {
            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .FirstOrDefaultAsync(u => u.Email == email.ToLower() && u.IsActive);
        }

        public async Task<IEnumerable<User>> GetUsersByRoleAsync(Role role)
        {
            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .Where(u => u.Role == role && u.IsActive)
                .OrderBy(u => u.FullName)
                .ToListAsync();
        }

        public async Task<User> CreateUserAsync(User user)
        {
            user.CreatedAt = DateTime.UtcNow;
            user.UpdatedAt = DateTime.UtcNow;
            user.IsActive = true; // Ensure new users are active
            
            _context.Users.Add(user);
            await _context.SaveChangesAsync();
            
            return await GetUserByIdIncludingInactiveAsync(user.UserId) ?? user;
        }

        public async Task<User> UpdateUserAsync(User user)
        {
            user.UpdatedAt = DateTime.UtcNow;
            _context.Users.Update(user);
            await _context.SaveChangesAsync();
            
            return await GetUserByIdIncludingInactiveAsync(user.UserId) ?? user;
        }

        // Soft Delete - Mark user as inactive instead of physical deletion
        public async Task<bool> DeleteUserAsync(int id)
        {
            try
            {
                var user = await _context.Users.FindAsync(id);
                if (user == null) return false;

                // Soft delete: Mark as inactive instead of removing
                user.IsActive = false;
                user.UpdatedAt = DateTime.UtcNow;

                await _context.SaveChangesAsync();
                return true;
            }
            catch (Exception)
            {
                return false;
            }
        }

        // Helper method to get user including inactive ones (for internal operations)
        private async Task<User?> GetUserByIdIncludingInactiveAsync(int id)
        {
            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .FirstOrDefaultAsync(u => u.UserId == id);
        }

        // Method to get all users including inactive (for admin purposes)
        public async Task<IEnumerable<User>> GetAllUsersIncludingInactiveAsync()
        {
            return await _context.Users
                .Include(u => u.Department)
                .Include(u => u.Designation)
                .OrderByDescending(u => u.CreatedAt)
                .ToListAsync();
        }

        // Method to reactivate a user
        public async Task<bool> ReactivateUserAsync(int id)
        {
            try
            {
                var user = await _context.Users.FindAsync(id);
                if (user == null) return false;

                user.IsActive = true;
                user.UpdatedAt = DateTime.UtcNow;

                await _context.SaveChangesAsync();
                return true;
            }
            catch (Exception)
            {
                return false;
            }
        }
    }
}
