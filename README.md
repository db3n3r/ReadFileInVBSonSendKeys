# ReadFileInVBSonSendKeys

Script VBS que lê um arquivo de texto e digita o conteúdo, linha por linha, na janela ativa do Windows.

## Como usar

1. Abra o programa que vai receber o texto.
2. Rode o script com o caminho do arquivo entre aspas:

   ```bat
   wscript sendkeys.vbs "C:\caminho\arquivo.txt"
   ```

3. Você tem **5 segundos** para clicar no campo em que o texto deve ser digitado.
4. Não use o teclado nem o mouse até o fim. O texto vai para a janela que estiver ativa, seja qual for.

O script aperta **Enter** depois de cada linha e leva pouco mais de meio segundo por linha.

Para interromper, encerre o processo `wscript.exe` no Gerenciador de Tarefas.

## Sobre o arquivo

- Salve em ANSI. Em UTF-8, os acentos saem errados.
- Use quebras de linha do Windows (CRLF), o padrão do Bloco de Notas.
- Os sinais `+ ^ % ~ ( ) { } [ ]` são digitados como texto comum.

## Como mudar a espera

O tempo fica nesta linha de `sendkeys.vbs`, em milissegundos:

```vbs
WScript.Sleep 5000
```
