# CaesarCipher

Небольшая библиотека C# в формате .NET DLL для шифрования и расшифрования шифром Цезаря. Поддерживаются английская (26 букв) и украинская (33 буквы) абетки. Регистр сохраняется; пробелы, цифры, пунктуация и другие символы не меняются.

Библиотека собрана как управляемая сборка **Any CPU** для .NET Framework 4.0 и выше. Предварительно собранная DLL находится в файле `CaesarCipher.dll`.

## Сборка

В Visual Studio Developer PowerShell, при установленном .NET Framework 4.0 Developer Pack, выполните:

```powershell
msbuild CaesarCipher.csproj /p:Configuration=Release
```

Собранная DLL появится в `build/Release/CaesarCipher.dll`.

Можно также собрать DLL компилятором .NET Framework напрямую:

```powershell
$framework = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319"
& "$framework\csc.exe" /nologo /target:library /out:CaesarCipher.dll /reference:"$framework\System.dll" CaesarCipher.cs
```

## Использование

Добавьте ссылку на `CaesarCipher.dll` в C# проект и вызовите методы:

```csharp
using CaesarCipher;

string encrypted = Cipher.Encrypt("Привіт, World!", 3);
string original = Cipher.Decrypt(encrypted, 3);
```

`Encrypt(string text, int shift)` шифрует текст, а `Decrypt(string text, int shift)` выполняет обратное преобразование. Сдвиг может быть отрицательным. Методы выбрасывают `ArgumentNullException`, если `text` равен `null`.

Шифр Цезаря предназначен для обучения и не обеспечивает современную защиту данных.
