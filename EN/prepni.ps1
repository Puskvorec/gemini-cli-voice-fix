[Console]::InputEncoding = [System.Text.Encoding]::UTF8
$d = [Console]::In.ReadToEnd() | ConvertFrom-Json
$p = ($d.prompt -as [string]).Trim().ToLower()
if ($p -eq "jenny") { Set-Content "$HOME\.gemini\hlas.txt" "en-US-JennyNeural" }
elseif ($p -eq "guy") { Set-Content "$HOME\.gemini\hlas.txt" "en-US-GuyNeural" }
elseif ($p -eq "sonia") { Set-Content "$HOME\.gemini\hlas.txt" "en-GB-SoniaNeural" }
elseif ($p -eq "sapi") { Set-Content "$HOME\.gemini\hlas.txt" "sapi" }
elseif ($p -eq "code on") { New-Item "$HOME\.gemini\kod.txt" -Type File -Force | Out-Null }
elseif ($p -eq "code off") { Remove-Item "$HOME\.gemini\kod.txt" -ErrorAction SilentlyContinue }
elseif ($p -match "stop|quiet") {
    Get-Process pwsh -ErrorAction SilentlyContinue | Where-Object { $_.Id -ne $PID -and $_.CommandLine -match "cti_odpoved" } | Stop-Process -Force
}
