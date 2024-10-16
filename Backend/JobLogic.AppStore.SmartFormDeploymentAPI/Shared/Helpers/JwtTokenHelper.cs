using Microsoft.IdentityModel.Tokens;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;

namespace Joblogic.AppStore.SmartFormDeploymentAPI.Shared.Helpers
{
    public static class JwtTokenHelper
    {
        public static string GenerateAccessToken(
            IEnumerable<Claim> claims,
            int expiresInMinutes,
            string audience,
            string issuer,
            string secretKey)
        {
            // TODO: Secret key should be base64 encoded
            byte[] symmetricKey = Encoding.UTF8.GetBytes(secretKey);

            DateTime utcNow = DateTime.UtcNow;

            var signingCredentials = new SigningCredentials(
                new SymmetricSecurityKey(symmetricKey),
                SecurityAlgorithms.HmacSha256);

            var jwt = new JwtSecurityToken(
                audience: audience,
                issuer: issuer,
                claims: claims,
                notBefore: utcNow,
                expires: utcNow.Add(TimeSpan.FromMinutes(expiresInMinutes)),
                signingCredentials: signingCredentials
            );

            string token = new JwtSecurityTokenHandler().WriteToken(jwt);

            return token;
        }

        public static ClaimsIdentity? GetClaimsIdentity(string token, string secretKey)
        {
            ClaimsPrincipal? principal = GetPrincipal(token, secretKey);

            if (principal == null)
                return null;

            if (principal.Identity is not ClaimsIdentity identity)
                return null;

            if (!identity.IsAuthenticated)
                return null;

            return identity;
        }

        public static ClaimsPrincipal? GetPrincipal(string token, string secretKey)
        {
            try
            {
                var tokenHandler = new JwtSecurityTokenHandler();
                var jwtToken = tokenHandler.ReadJwtToken(token);

                if (jwtToken == null)
                    return null;

                // TODO: Secret key should be base64 encoded
                byte[] symmetricKey = Encoding.UTF8.GetBytes(secretKey);

                var validationParameters = new TokenValidationParameters
                {
                    RequireExpirationTime = false,
                    ValidateIssuer = false,
                    ValidateAudience = false,
                    IssuerSigningKey = new SymmetricSecurityKey(symmetricKey)
                };

                return tokenHandler.ValidateToken(token, validationParameters, out SecurityToken securityToken);
            }
            catch
            {
                return null;
            }
        }
    }
}
