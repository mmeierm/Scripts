#include <File.au3>
#include <FileConstants.au3>





Local $SourceDir = "C:\ProgramData\RockwellControlFlashShim"
Local $files[2] = ["setup32.exe", "lzwserv.exe"]

For $fileName In $files
    Local $source = $SourceDir & "\" & $fileName
    Local $destination = @WorkingDir & "\" & $fileName

    If Not FileExists($source) Then
        Fail("Source file not found: " & $source)
    EndIf

    If Not FileCopy($source, $destination, $FC_OVERWRITE) Then
        Fail("Could not copy: " & $source & " to " & $destination)
    EndIf
Next

ShellExecute('"' & @WorkingDir & "\" & 'setup32.exe"', '', @WorkingDir)
If @error Then
    Fail("Could not launch setup32.exe")
EndIf

Func Fail($message)
    ConsoleWriteError($message & @CRLF)
    MsgBox(16, "Setup launcher", $message)
    Exit 1
EndFunc