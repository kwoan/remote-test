. "$PSScriptRoot\Calculator.ps1"

Describe 'Add-Numbers' {
    It 'adds two positive numbers' {
        Add-Numbers -A 2 -B 3 | Should Be 5
    }
    It 'adds negative numbers' {
        Add-Numbers -A -4 -B -6 | Should Be -10
    }
    It 'adds a positive and a negative number' {
        Add-Numbers -A 10 -B -3 | Should Be 7
    }
    It 'adds zero' {
        Add-Numbers -A 0 -B 7 | Should Be 7
    }
    It 'adds decimals' {
        Add-Numbers -A 1.5 -B 2.25 | Should Be 3.75
    }
}

Describe 'Divide-Numbers' {
    It 'divides two positive numbers' {
        Divide-Numbers -A 10 -B 2 | Should Be 5
    }
    It 'returns a decimal result' {
        Divide-Numbers -A 7 -B 2 | Should Be 3.5
    }
    It 'divides by a negative number' {
        Divide-Numbers -A 9 -B -3 | Should Be -3
    }
    It 'divides zero by a number' {
        Divide-Numbers -A 0 -B 5 | Should Be 0
    }
    It 'throws when dividing by zero' {
        { Divide-Numbers -A 5 -B 0 } | Should Throw
    }
    It 'throws DivideByZeroException when dividing by zero' {
        $caught = $null
        try { Divide-Numbers -A 5 -B 0 } catch { $caught = $_.Exception }
        $caught.GetType().Name | Should Be 'DivideByZeroException'
    }
}
