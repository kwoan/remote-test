function Add-Numbers {
    param(
        [Parameter(Mandatory = $true)][double]$A,
        [Parameter(Mandatory = $true)][double]$B
    )
    return $A + $B
}

function Divide-Numbers {
    param(
        [Parameter(Mandatory = $true)][double]$A,
        [Parameter(Mandatory = $true)][double]$B
    )
    if ($B -eq 0) {
        throw [System.DivideByZeroException]::new('0으로 나눌 수 없습니다.')
    }
    return $A / $B
}
