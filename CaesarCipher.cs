using System;
using System.Text;

namespace CaesarCipher
{
    /// <summary>
    /// Encrypts and decrypts strings with the Caesar cipher.
    /// English and Ukrainian letters are rotated within their own alphabets.
    /// </summary>
    public static class Cipher
    {
        private const string LatinUpper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
        private const string LatinLower = "abcdefghijklmnopqrstuvwxyz";

        private const string UkrainianUpper =
            "\u0410\u0411\u0412\u0413\u0490\u0414\u0415\u0404\u0416\u0417\u0418\u0406\u0407\u0419" +
            "\u041A\u041B\u041C\u041D\u041E\u041F\u0420\u0421\u0422\u0423\u0424\u0425\u0426" +
            "\u0427\u0428\u0429\u042C\u042E\u042F";

        private const string UkrainianLower =
            "\u0430\u0431\u0432\u0433\u0491\u0434\u0435\u0454\u0436\u0437\u0438\u0456\u0457\u0439" +
            "\u043A\u043B\u043C\u043D\u043E\u043F\u0440\u0441\u0442\u0443\u0444\u0445\u0446" +
            "\u0447\u0448\u0449\u044C\u044E\u044F";

        /// <summary>Encrypts text using the supplied Caesar shift.</summary>
        public static string Encrypt(string text, int shift)
        {
            return Transform(text, (long)shift);
        }

        /// <summary>Decrypts text encrypted with the supplied Caesar shift.</summary>
        public static string Decrypt(string text, int shift)
        {
            return Transform(text, -(long)shift);
        }

        private static string Transform(string text, long shift)
        {
            if (text == null)
            {
                throw new ArgumentNullException("text");
            }

            StringBuilder result = new StringBuilder(text.Length);
            for (int i = 0; i < text.Length; i++)
            {
                char value = text[i];
                char rotated;
                if (TryRotate(value, LatinUpper, shift, out rotated) ||
                    TryRotate(value, LatinLower, shift, out rotated) ||
                    TryRotate(value, UkrainianUpper, shift, out rotated) ||
                    TryRotate(value, UkrainianLower, shift, out rotated))
                {
                    result.Append(rotated);
                }
                else
                {
                    result.Append(value);
                }
            }

            return result.ToString();
        }

        private static bool TryRotate(char value, string alphabet, long shift,
                                      out char rotated)
        {
            int index = alphabet.IndexOf(value);
            if (index < 0)
            {
                rotated = value;
                return false;
            }

            long length = alphabet.Length;
            int offset = (int)(((shift % length) + length) % length);
            rotated = alphabet[(index + offset) % alphabet.Length];
            return true;
        }
    }
}
