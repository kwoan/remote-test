# remote-test

PowerShell로 만든 간단한 계산기입니다.

## 파일

- `Calculator.ps1`: `Add-Numbers`(덧셈), `Divide-Numbers`(나눗셈, 0으로 나누면 오류)
- `Calculator.Tests.ps1`: Pester 테스트

## 테스트 실행

```powershell
Invoke-Pester -Script .\Calculator.Tests.ps1
```
