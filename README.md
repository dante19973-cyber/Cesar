# CaesarCipher

Небольшая библиотека C# в формате .NET DLL для шифрования и расшифрования шифром Цезаря. Поддерживаются английская (26 букв) и украинская (33 буквы) абетки. Регистр сохраняется; пробелы, цифры, пунктуация и другие символы не меняются.

Библиотека собрана как управляемая сборка **Any CPU** для .NET Framework 4.0. Предварительно собранная DLL находится в файле `CaesarCipher.dll`.

## Сборка

Установите .NET SDK, затем выполните:

```powershell
dotnet build .\CaesarCipher.csproj --configuration Release
```

Собранная DLL появится в `bin/Release/net40/CaesarCipher.dll`.

Если нужен прямой вызов компилятора .NET Framework, выполните:

```powershell
$framework = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319"
& "$framework\csc.exe" /nologo /target:library /out:CaesarCipher.dll /reference:"$framework\System.dll" CaesarCipher.cs Properties\AssemblyInfo.cs
```

## Использование

Добавьте ссылку на `CaesarCipher.dll` в C# проект и вызовите методы:

```csharp
using CaesarCipher;

string encrypted = Cipher.Encrypt("Привіт, World!", 3);
string original = Cipher.Decrypt(encrypted, 3);
```

`Encrypt(string text, int shift)` шифрует текст, а `Decrypt(string text, int shift)` выполняет обратное преобразование. Сдвиг может быть отрицательным. Методы выбрасывают `ArgumentNullException`, если `text` равен `null`.

## Пакет NuGet

Идентификатор пакета: `Dante19973.CaesarCipher`, версия `1.0.0`.

Чтобы собрать пакет `.nupkg`, выполните:

```powershell
dotnet pack .\CaesarCipher.csproj --configuration Release --output .\build\Release
```

Пакет появится в `build/Release/Dante19973.CaesarCipher.1.0.0.nupkg`. В среде без .NET SDK можно собрать DLL и пакет скриптом `Pack-NuGet.ps1`. После входа в аккаунт NuGet.org загрузите `.nupkg` через страницу Upload. Перед отправкой проверьте отображение README и доступность идентификатора пакета.

Для публикации через командную строку получите API-ключ в настройках аккаунта NuGet.org и храните его отдельно от репозитория. Никогда не добавляйте ключ в исходный код или файлы проекта.

Шифр Цезаря предназначен для обучения и не обеспечивает современную защиту данных.
