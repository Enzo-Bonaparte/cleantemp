Função para limpar uma pasta
function Limpar-Pasta($caminho) {
    if (Test-Path $caminho) {
        Write-Host "Limpando: $caminho"
        Get-ChildItem -Path $caminho -Recurse -Force | Remove-Item -Force -Recurse
        Write-Host "Concluído: $caminho"
    } else {
        Write-Warning "Pasta não encontrada: $caminho"
    }
}

Limpar pasta Temp
Limpar-Pasta "C:\Windows\Temp"

Limpar pasta %Temp%
$envTemp = [System.Environment]::GetEnvironmentVariable("Temp", [System.EnvironmentVariableTarget]::User)
Limpar-Pasta $envTemp

Limpar pasta Prefetch
Limpar-Pasta "C:\Windows\Prefetch"

Write-Host "Limpeza concluída!"
