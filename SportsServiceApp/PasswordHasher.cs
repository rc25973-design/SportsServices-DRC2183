using System;
using System.Security.Cryptography;

namespace SportsServiceApp
{
    // Salted PBKDF2-SHA256. Stored form: "iterations.salt.hash" (Base64 parts).
    public static class PasswordHasher
    {
        private const int Iterations = 100000;
        private const int SaltBytes = 16;
        private const int HashBytes = 32;

        public static string Hash(string password)
        {
            byte[] salt = new byte[SaltBytes];
            using (RandomNumberGenerator rng = RandomNumberGenerator.Create())
            {
                rng.GetBytes(salt);
            }

            using (Rfc2898DeriveBytes kdf = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                return Iterations + "." + Convert.ToBase64String(salt) + "." + Convert.ToBase64String(kdf.GetBytes(HashBytes));
            }
        }

        public static bool Verify(string password, string stored)
        {
            string[] parts = (stored ?? "").Split('.');
            int iterations;
            if (parts.Length != 3 || !int.TryParse(parts[0], out iterations)) return false;

            byte[] salt = Convert.FromBase64String(parts[1]);
            byte[] expected = Convert.FromBase64String(parts[2]);

            using (Rfc2898DeriveBytes kdf = new Rfc2898DeriveBytes(password, salt, iterations, HashAlgorithmName.SHA256))
            {
                byte[] actual = kdf.GetBytes(expected.Length);

                // Compare every byte so the time taken does not leak how much matched.
                int diff = 0;
                for (int i = 0; i < expected.Length; i++) diff |= actual[i] ^ expected[i];
                return diff == 0;
            }
        }
    }
}
