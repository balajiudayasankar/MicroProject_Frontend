using System.Security.Claims;

namespace OKRManagementSystem.Utils
{
    public class AuthenticationMiddleware
    {
        private readonly RequestDelegate _next;

        public AuthenticationMiddleware(RequestDelegate next)
        {
            _next = next;
        }

        public async Task InvokeAsync(HttpContext context)
        {
            var path = context.Request.Path.Value?.ToLower();
            if (path != null && (path.Contains("/auth/login") || path.Contains("/swagger") || path.Contains("/health")))
            {
                await _next(context);
                return;
            }

            if (!context.User.Identity?.IsAuthenticated == true)
            {
                var userIdClaim = context.User.FindFirst(ClaimTypes.NameIdentifier);
                var roleClaim = context.User.FindFirst(ClaimTypes.Role);
                
                if (userIdClaim != null && roleClaim != null)
                {
                    context.Request.Headers.Add("X-User-Id", userIdClaim.Value);
                    context.Request.Headers.Add("X-User-Role", roleClaim.Value);
                }
            }

            await _next(context);
        }
    }
}
