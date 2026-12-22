# PS1

პატარა PowerShell პაკეტები Windows-ისთვის. თითო ამოცანა ცალკე საქაღალდეშია.

| პაკეტი | რას აკეთებს |
|---|---|
| [vscode-student-extensions](vscode-student-extensions) | ადმინისტრატორის VS Code პლაგინებს მოსწავლის ანგარიშშიც აყენებს |

## vscode-student-extensions

1. მოსწავლის ანგარიშში დახურე VS Code.
2. ადმინისტრატორის ანგარიშიდან გახსენი Windows PowerShell 5.1 (Admin), გადადი პაკეტის საქაღალდეში და გაუშვი:

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-StudentExtensions.ps1 -Student STUDENT
```

`STUDENT` არის მოსწავლის საქაღალდის სახელი `C:\Users`-ში.
