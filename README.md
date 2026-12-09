# Caesar DLL

Windows DLL in C++17 for Caesar cipher encryption and decryption of UTF-8
strings. It rotates English letters through the 26-letter English alphabet and
Ukrainian letters through the 33-letter Ukrainian alphabet. Letter case is
preserved. Spaces, punctuation, digits, emoji, and other Unicode characters
are left unchanged.

## Build

From a Visual Studio Developer PowerShell or Developer Command Prompt:

```powershell
cmake -S . -B build -A x64
cmake --build build --config Release
```

The DLL will be created at `build/Release/caesar.dll` (along with its import
library, `caesar.lib`). Use `-A Win32` instead of `-A x64` to build a 32-bit DLL.

## C++ usage

Include `include/caesar.h`, link against `caesar.lib`, and place `caesar.dll`
beside the application executable or in a directory on the Windows DLL search
path:

```cpp
#include "caesar.h"
#include <string>

int main() {
    const char* message = "Привіт, World!";
    const std::size_t needed = caesar_encrypt_utf8(message, 3, nullptr, 0);
    if (needed == 0) return 1;

    std::string encrypted(needed, '\0');
    if (caesar_encrypt_utf8(message, 3, encrypted.data(), encrypted.size()) != needed) {
        return 1;
    }
    encrypted.resize(needed - 1);
}
```

The exported functions are `caesar_encrypt_utf8` and `caesar_decrypt_utf8`.
Both return the required output buffer size in bytes, including the terminating
NUL. Call with `output == nullptr` to query the size. If the buffer is too
small, the function returns the required size without writing output. A return
value of `0` indicates a null input, invalid UTF-8, or an allocation failure.
