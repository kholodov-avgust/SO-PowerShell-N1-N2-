# Cria 3 processos em ALTA prioridade
1..3 | ForEach-Object { 
    Start-Process powershell `
        -ArgumentList "-NoProfile -Command Write-Host 'Estressando a CPU...'; while (`$true) { [Math]::Sqrt(99999) }" `
        -WindowStyle Hidden 
}

___________________________________________________

# Altera a prioridade dos processos para BAIXA
Get-Process powershell | `
    Where-Object { (Get-CimInstance Win32_Process -Filter "ProcessId = $($_.Id)").CommandLine -match 'Sqrt' } | `
    Stop-Process -Force