$ranked = Get-Content .\input | Group-Object | Sort-Object Count -Descending | ForEach-Object { [long]$_.Name }
"P1: $($ranked[0] * $ranked[1] * $ranked[2])"
"P2: $($ranked[-1] * $ranked[-2] * $ranked[-3])"
