Set fso=CreateObject("Scripting.FileSystemObject")

If WScript.Arguments.Count = 0 Then
   WScript.Echo "Uso: wscript sendkeys.vbs ""C:\caminho\arquivo.txt"""
   WScript.Quit 1
End If

filename = WScript.Arguments(0)
If Not fso.FileExists(filename) Then
   WScript.Echo "Arquivo nao encontrado: " & filename
   WScript.Quit 1
End If

listFile = fso.OpenTextFile(filename).ReadAll
listLines = Split(listFile, vbCrLf)
i = 0
WScript.Sleep 5000

For Each line In listLines
   Set WshShell = WScript.CreateObject("WScript.Shell")
   WScript.Sleep 500
   WshShell.SendKeys EscapaSendKeys(line)
   WScript.Sleep 100
   WshShell.SendKeys "{ENTER}"

Next

'Coloca entre chaves os sinais que o SendKeys trata como comandos
Function EscapaSendKeys(texto)
   Dim i, c, saida
   For i = 1 To Len(texto)
      c = Mid(texto, i, 1)
      If InStr("+^%~(){}[]", c) > 0 Then c = "{" & c & "}"
      saida = saida & c
   Next
   EscapaSendKeys = saida
End Function
