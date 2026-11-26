[Console]::InputEncoding = [System.Text.Encoding]::UTF8
$d = [Console]::In.ReadToEnd() | ConvertFrom-Json
$p = ($d.prompt -as [string]).Trim().ToLower()
if ($p -eq "vlasta") { Set-Content "$HOME\.gemini\hlas.txt" "cs-CZ-VlastaNeural" }
elseif ($p -eq "antonin") { Set-Content "$HOME\.gemini\hlas.txt" "cs-CZ-AntoninNeural" }
elseif ($p -eq "jakub") { Set-Content "$HOME\.gemini\hlas.txt" "jakub" }
elseif ($p -eq "kod on") { New-Item "$HOME\.gemini\kod.txt" -Type File -Force | Out-Null }
elseif ($p -eq "kod off") { Remove-Item "$HOME\.gemini\kod.txt" -ErrorAction SilentlyContinue }
elseif ($p -match "ticho") {
    Get-Process pwsh -ErrorAction SilentlyContinue | Where-Object { $_.Id -ne $PID -and $_.CommandLine -match "cti_odpoved" } | Stop-Process -Force
}
