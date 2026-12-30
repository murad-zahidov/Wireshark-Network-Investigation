# 🔍 Network Traffic Analysis – Suspicious Activity Investigation

![Wireshark](https://img.shields.io/badge/Tool-Wireshark-1679A7) ![Focus](https://img.shields.io/badge/Focus-Blue%20Team-blue) ![Detection](https://img.shields.io/badge/Detection-Suricata%20%7C%20YARA-orange)

PCAP analizi: PNG kimi gizlədilmiş payload-un yüklənməsindən SMTP ilə credential exfiltration-a qədər bütün zəncirin araşdırılması.

📄 **[Tam report](report/REPORT.md)**  ·  🧾 **[IoC (CSV)](iocs/iocs.csv)**

## Hücum zənciri

```mermaid
flowchart LR
    A["DESKTOP-WIN11PC<br>192.168.1.27"] -->|HTTP GET| B["savory.com.bd<br>Ztvfo.png"]
    B -->|XOR deşifrə| C[".NET DLL<br>Gdbtshcw.dll"]
    C -.->|public IP| D["api.ipify.org"]
    C -.->|SMTP 587| E["mail.transgear.in"]
    E --> F["Hücumçunun<br>e-mail ünvanı"]
```

*Qırıq xətlər vaxt ardıcıllığına əsaslanan nəticədir.*

## Əsas tapıntılar

- `Ztvfo.png` şəkil deyil, **19 baytlıq XOR açarı ilə şifrələnmiş .NET DLL-dir**.
- VirusTotal: **12/62** (2026-12-29).
- Sistem məlumatları və **8 giriş məlumatı** şifrələnməmiş SMTP ilə göndərilib.
- Malware ailəsi: **Agent Tesla variantı (ehtimal ki, OriginLogger)**, Unit 42-yə əsasən.

## Indicators of Compromise (IoC)

> Təsadüfən açılmaması üçün dəyərlər *defang* edilib. SIEM-ə import üçün [`iocs.csv`](iocs/iocs.csv) faylından istifadə edin.

### Şəbəkə

| Tip | Dəyər | Qeyd |
|---|---|---|
| URL | `hxxp://savory[.]com[.]bd/sav/Ztvfo.png` | Payload |
| Domain / IP | `savory[.]com[.]bd` / `45.56.99[.]101` | Ehtimal ki, ələ keçirilmiş legitim sayt |
| SMTP | `mail.transgear[.]in` / `204.11.58[.]28:587` | Exfiltration serveri (shared hosting) |
| E-mail | `marketing@transgear[.]in` | Göndərən / AUTH hesabı |
| E-mail | `zaritkt@arhitektondizajn[.]com` | Alıcı |
| Subject | `PW_<user>/<host>` | Exfil məktubunun formatı |

### Fayllar

| Fayl | SHA256 |
|---|---|
| `Ztvfo.png` (şifrəli) | `90d977ca0a3331d78005912d2b191d26e33fa2c6ef17602d6173164ba83fd85e` |
| `Gdbtshcw.dll` (deşifrə) | `3883d374ba0736254a89e310b86f3c3769adcaed471b103b5c0a8a2f16cf5c8d` |

| Fayl | MD5 | SHA1 |
|---|---|---|
| `Ztvfo.png` | `b559c03278a6148404bcf3cd89656848` | `aaaad89801568b12106b8e3b6c0416c36710107a` |
| `Gdbtshcw.dll` | `2579fae29cf9aeb9ee3e64313acf8b8d` | `c22f646bf95c657518c6770a076f9217bc967d10` |

### Kontekst göstəriciləri (tək başına bloklama üçün deyil)

| Tip | Dəyər |
|---|---|
| Domain | `api.ipify[.]org` |
| JA3 | `3b5074b1b5d032e5620f69f9f700ff0e` |

## Faydalı Wireshark filterləri

```
http.request or tls.handshake.type eq 1
dns.qry.name contains "savory" or dns.qry.name contains "transgear"
tcp.stream eq 0        # payload yüklənməsi
tcp.stream eq 2        # SMTP exfiltration
nbns or smb            # host adı
```

## Repo strukturu

```
├── README.md
├── report/REPORT.md       # Tam analiz hesabatı
├── screenshots/           # Sübutlar
├── iocs/iocs.csv
├── detection/             # Suricata və YARA qaydaları
└── scripts/               # Statik payload analizi
```

## Bacarıqlar

PCAP analizi · HTTP/DNS/SMTP/TLS · Statik analiz · XOR deşifrə · Threat Intelligence · MITRE ATT&CK · Detection Engineering

## ⚠️ Təhlükəsizlik qeydi

Repoda PCAP və zərərli fayl **yoxdur**. PCAP [Unit 42 Wireshark-quizzes](https://github.com/pan-unit42/Wireshark-quizzes) reposundan götürülə bilər. Nümunə ilə yalnız izolyasiya olunmuş VM-də işləyin.

*Tədris və portfolio məqsədilə hazırlanıb.*
