# Indicators of Compromise

Values are defanged. Use [indicators.csv](indicators.csv) for SIEM import.

## Network

| Type | Indicator | Context | Confidence |
|---|---|---|---|
| URL | `hxxp://savory[.]com[.]bd/sav/Ztvfo.png` | Payload download | High |
| Domain | `savory[.]com[.]bd` | Likely compromised legitimate site | High |
| IP | `45.56.99[.]101` | Payload server | High |
| Domain | `mail.transgear[.]in` | Exfiltration server | High |
| IP | `204.11.58[.]28` | TCP/587, shared hosting | Medium |

## Email

| Type | Indicator | Context |
|---|---|---|
| Sender | `marketing@transgear[.]in` | Likely compromised account |
| Recipient | `zaritkt@arhitektondizajn[.]com` | Receives stolen data |
| Subject | `PW_<user>/<host>` | Exfiltration format |

## Files

| File | Hash type | Value |
|---|---|---|
| `Ztvfo.png` | SHA256 | `90d977ca0a3331d78005912d2b191d26e33fa2c6ef17602d6173164ba83fd85e` |
| `Ztvfo.png` | SHA1 | `aaaad89801568b12106b8e3b6c0416c36710107a` |
| `Ztvfo.png` | MD5 | `b559c03278a6148404bcf3cd89656848` |
| `Gdbtshcw.dll` | SHA256 | `3883d374ba0736254a89e310b86f3c3769adcaed471b103b5c0a8a2f16cf5c8d` |
| `Gdbtshcw.dll` | SHA1 | `c22f646bf95c657518c6770a076f9217bc967d10` |
| `Gdbtshcw.dll` | MD5 | `2579fae29cf9aeb9ee3e64313acf8b8d` |

## Context only (do not block on these alone)

| Type | Indicator | Reason |
|---|---|---|
| Domain | `api.ipify[.]org` | Legitimate public IP service |
| JA3 | `3b5074b1b5d032e5620f69f9f700ff0e` | Also used by legitimate applications |
