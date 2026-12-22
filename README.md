# PS1

პატარა PowerShell პაკეტები Windows-ისთვის. თითო ამოცანა ცალკე საქაღალდეშია.

| პაკეტი | რას აკეთებს |
|---|---|
| [vscode-python](vscode-python) | VS Code-ში Microsoft-ის Python პლაგინს აყენებს |
| [vscode-student-extensions](vscode-student-extensions) | ადმინისტრატორის VS Code პლაგინებს მოსწავლის ანგარიშშიც აყენებს |

## vscode-student-extensions

1. მოსწავლის ანგარიშში დახურე VS Code.
2. ადმინისტრატორის ანგარიშიდან გახსენი Windows PowerShell 5.1 (Admin), გადადი პაკეტის საქაღალდეში და გაუშვი:

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-StudentExtensions.ps1 -Student STUDENT
```

`STUDENT` არის მოსწავლის საქაღალდის სახელი `C:\Users`-ში.

## vscode-python

მიმდინარე ანგარიშში (Windows PowerShell 5.1, ჩვეულებრივი ფანჯარა):

```powershell
irm https://raw.githubusercontent.com/avtotrainer/PS1/main/vscode-python/Install-VSCodePython.ps1 | iex
```

მოსწავლის ანგარიშში (Windows PowerShell 5.1, Admin; მოსწავლესთან VS Code დახურული უნდა იყოს):

```powershell
$s = irm https://raw.githubusercontent.com/avtotrainer/PS1/main/vscode-python/Install-VSCodePython.ps1
& ([scriptblock]::Create($s)) -Student STUDENT
```
