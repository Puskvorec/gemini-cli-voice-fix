$m = New-Object System.Threading.Mutex($false, "Global\GeminiHlasMutex")
if (!$m.WaitOne(30000)) { exit }
try {
    [Console]::InputEncoding = [System.Text.Encoding]::UTF8
    $d = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $t = ($d.prompt_response -as [string]).Trim()
    if (!$t) { exit }

    $last = "$HOME\.gemini\posledni.txt"
    if ((Test-Path $last) -and ((Get-Content $last -Raw -Encoding UTF8).Trim() -eq $t)) { exit }
    Set-Content $last $t -Encoding UTF8

    $hlas = if (Test-Path "$HOME\.gemini\hlas.txt") { (Get-Content "$HOME\.gemini\hlas.txt" -Raw).Trim() } else { "cs-CZ-VlastaNeural" }

    if (!(Test-Path "$HOME\.gemini\kod.txt")) {
        $t = [regex]::Replace($t, "(?s)\x60\x60\x60.*?\x60\x60\x60", " blok k$([char]0x00F3)du ")
        $t = [regex]::Replace($t, "https?://\S+", " odkaz ")
        $t = [regex]::Replace($t, "[A-Za-z]:\\[\w\\\.\-\s]+", " cesta k souboru ")
        $t = [regex]::Replace($t, "[*#\x60>_~\[\]\(\)\|]", " ")
        $t = [regex]::Replace($t, "\s+", " ").Trim()
    }

    $vety = [regex]::Split($t, "(?<=[.!?])\s+") | Where-Object { $_.Trim() -ne "" }
    if ($vety.Count -gt 1) {
        $ciste = @()
        foreach ($v in $vety) {
            $k = ($v -replace "\s+", "")
            if ($k.Length -gt 10) { $k = $k.Substring($k.Length - 10) }
            if ($ciste.Count -eq 0 -or -not ($ciste -join " " -replace "\s+", "").Contains($k)) {
                $ciste += $v
            }
        }
        $t = $ciste -join " "
    }

    if ($t.Trim()) {
        if ($hlas -eq "jakub") {
            $v = New-Object -ComObject SAPI.SpVoice
            $v.Voice = ($v.GetVoices() | Where-Object { $_.GetDescription() -match "Jakub" } | Select-Object -First 1)
            $v.Rate = 0
            $null = $v.Speak($t)
        } else {
            $mp3 = "$HOME\.gemini\hlas.mp3"
            $wav = "$HOME\.gemini\hlas.wav"
            Remove-Item $mp3, $wav -ErrorAction SilentlyContinue
            & edge-tts --voice $hlas --rate=+0% --text "$($t.Trim())" --write-media $mp3 2>$null
            if (Test-Path $mp3) {
                & ffmpeg -y -i $mp3 $wav 2>$null
                if (Test-Path $wav) {
                    (New-Object System.Media.SoundPlayer $wav).PlaySync()
                }
            }
        }
    }
} finally {
    $m.ReleaseMutex()
    $m.Dispose()
}
