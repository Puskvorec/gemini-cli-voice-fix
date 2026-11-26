# Gemini CLI – Hlasový výstup a oprava duplicitních konců vět (Česky)

> **Poznámka autora:** Nejsem žádný korporátní vývojář – jsem obyčejný, tvrdohlavý český uživatel, kterému vadilo, že Gemini CLI při delších odpovědích lepí konec věty dvakrát za sebe a při hlasovém předčítání se to pak opakuje dokola. Dal jsem dohromady tuhle lokální opravu s přirozenými českými hlasy a dávám ji volně k dispozici všem, kdo řeší stejný problém.

## Co balíček řeší
1. **Odstraňuje chybu Gemini CLI s opakováním konce odpovědi:** Automaticky porovná věty a vyhodí duplicitní slepenec na konci textu dřív, než začne mluvit.
2. **Přirozené české hlasy zdarma:** Podporuje neurální hlasy **Vlasta** (`cs-CZ-VlastaNeural`), **Antonín** (`cs-CZ-AntoninNeural`) i offline systémový hlas **Jakub** (Windows SAPI).
3. **Čisté čtení bez balastu:** Nahrazuje bloky kódu, dlouhé cesty k souborům a URL odkazy krátkým lidským označením (`blok kódu`, `cesta k souboru`, `odkaz`).

## Požadavky (Windows)
* **PowerShell 7** (`pwsh`) – instalace: `winget install Microsoft.PowerShell`
* **Python + edge-tts** – instalace: `pip install edge-tts`
* **FFmpeg** – instalace: `winget install Gyan.FFmpeg` (musí být dostupný v systémové `PATH`)

## Instalace (složka `CZ`)
1. Zkopírujte soubory ze složky **`CZ`** (`cti_odpoved.ps1`, `prepni.ps1`) a kořenový soubor **`settings.json`** do své uživatelské složky:
   `%USERPROFILE%\.gemini\` (obvykle `C:\Users\VaseJmeno\.gemini\`).
2. Pokud už soubor `settings.json` máte, přidejte do něj pouze sekci `"hooks"` ze souboru `settings.json`.
3. Spusťte v terminálu `gemini`.

## Ovládací povely přímo v chatu Gemini CLI
* **`vlasta`** – přepne na ženský hlas Vlasta (výchozí)
* **`antonin`** – přepne na mužský hlas Antonín
* **`jakub`** – přepne na offline hlas Jakub (bez internetu)
* **`kod on` / `kod off`** – zapne nebo vypne čtení kódu a znaků
* **`ticho`** (nebo klávesa **`Esc`**) – okamžitě umlčí přehrávání
