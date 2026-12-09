#ifndef CAESAR_H
#define CAESAR_H

#include <stddef.h>

#ifdef CAESAR_DLL_EXPORTS
#  define CAESAR_API __declspec(dllexport)
#else
#  define CAESAR_API __declspec(dllimport)
#endif

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Encrypts or decrypts a UTF-8 string using the Caesar cipher.
 * Supported alphabets: English (26 letters) and Ukrainian (33 letters).
 * Other Unicode characters are copied unchanged. Negative shifts are valid.
 *
 * Returns required output capacity in bytes, including the terminating NUL.
 * Pass output == NULL to query the required capacity. If output is non-NULL
 * but too small, no output is written. Returns 0 for NULL input, invalid UTF-8,
 * or an internal allocation failure.
 */
CAESAR_API size_t __cdecl caesar_encrypt_utf8(
    const char* input, int shift, char* output, size_t output_capacity);
CAESAR_API size_t __cdecl caesar_decrypt_utf8(
    const char* input, int shift, char* output, size_t output_capacity);

#ifdef __cplusplus
}
#endif

#endif
