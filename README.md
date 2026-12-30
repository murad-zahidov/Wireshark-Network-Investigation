# 🔍 Wireshark Network Investigation

### From a fake PNG download to credential exfiltration over SMTP

![Wireshark](https://img.shields.io/badge/Wireshark-PCAP%20Analysis-1679A7)
![Role](https://img.shields.io/badge/Role-Blue%20Team%20%2F%20SOC-blue)
![Detection](https://img.shields.io/badge/Detection-Suricata%20%7C%20YARA-orange)
![Verdict](https://img.shields.io/badge/Verdict-True%20Positive-red)

A SOC-style investigation of a Windows infection captured in a single PCAP. It reconstructs the attack chain, decrypts the downloaded payload, identifies the stolen data and turns the findings into tested detection rules.

---

## 📌 Executive Summary

Host `192.168.1.27` (`DESKTOP-WIN11PC`) downloaded `Ztvfo.png` over plain HTTP. The file is not an image: it is a **.NET DLL encrypted with a repeating 19-byte XOR key**. About 25 seconds later the host looked up its public IP address, then sent system details and **8 sets of saved credentials** to an external mailbox over unencrypted SMTP.

| Item | Finding |
|---|---|
| **Date (UTC)** | 2023-01-05, 22:51 |
| **Severity** | High |
| **Victim** | `192.168.1.27` · `DESKTOP-WIN11PC` · `windows11user` |
| **Malware family** | Agent Tesla variant, possibly OriginLogger (attribution by Unit 42) |
| **Delivery** | HTTP download disguised as a PNG |
| **Exfiltration** | SMTP, TCP/587, no TLS |
| **Impact** | Email and web account credentials stolen |

## ⛓️ Attack Chain

```mermaid
flowchart LR
    A["Victim host<br>192.168.1.27"] -->|1. HTTP GET| B["savory.com.bd<br>Ztvfo.png"]
    B -->|2. XOR decryption| C[".NET DLL<br>Gdbtshcw.dll"]
    C -.->|3. Public IP lookup| D["api.ipify.org"]
    C -.->|4. SMTP 587| E["mail.transgear.in"]
    E -->|5. Email delivery| F["Attacker mailbox"]
```

*Dashed lines are inferred from timing. A PCAP does not show which process opened a connection.*

## 🕒 Timeline (UTC)

| Time | Event |
|---|---|
| 22:51:00.22 | DNS resolves `savory.com.bd` to `45.56.99.101` |
| 22:51:00.32 | `GET /sav/Ztvfo.png` |
| 22:51:01.31 | Download completes (664,576 bytes) |
| 22:51:26.07 | TLS connection to `api.ipify.org` |
| 22:51:30.49 | SMTP session opens to `204.11.58.28:587` |
| 22:51:31.45 | Server accepts the email with the stolen data |
| 22:53:09.87 | SMTP session closes |

## 🔬 Key Evidence

**The "image" carries no PNG signature**

![Payload bytes](Evidence/Screenshots/12-payload-bytes.png)

A valid PNG starts with `89 50 4E 47`. This file starts with `1E 3C F8 64`. XOR with the key `Sfhdjkpkowgnpcgoshb` yields a valid `MZ` executable.

**Threat intelligence: 12 of 62 engines flagged the file (checked 2026-12-29)**

![VirusTotal](Evidence/Screenshots/10-virustotal-detection.png)

**Stolen data leaving the network in cleartext** (password redacted)

![SMTP stream](Evidence/Screenshots/15-smtp-stream.png)

## ✅ Validation

The XOR key and the SHA256 hashes of both the encrypted and decrypted files match [Unit 42's published IoC file](https://github.com/pan-unit42/tweets/blob/master/2023-01-05-IOCs-from-Agent-Tesla-variant-infection.txt).

## 📂 Detailed Analysis

| Document | What it covers |
|---|---|
| [Network Overview](Analysis/Network-Overview.md) | Capture statistics, protocols, conversations, DNS |
| [Host Identification](Analysis/Host-Identification.md) | Victim details recovered from network traffic |
| [HTTP Analysis](Analysis/HTTP-Analysis.md) | Payload download and object extraction |
| [Payload Analysis](Analysis/Payload-Analysis.md) | Hashing, VirusTotal, XOR decryption, PE metadata |
| [SMTP Analysis](Analysis/SMTP-Analysis.md) | Exfiltration session and stolen data |
| [Indicators of Compromise](IOCs/Indicators.md) | Network, file and email IoCs |
| [SOC Incident Report (PDF, Azerbaijani)](Reports/SOC_Incident_Report.pdf) | Full incident report |

## 🎯 Top Indicators

| Type | Indicator (defanged) |
|---|---|
| URL | `hxxp://savory[.]com[.]bd/sav/Ztvfo.png` |
| IP | `45.56.99[.]101` |
| SMTP server | `mail.transgear[.]in` (`204.11.58[.]28:587`) |
| Recipient | `zaritkt@arhitektondizajn[.]com` |
| SHA256 (encrypted) | `90d977ca0a3331d78005912d2b191d26e33fa2c6ef17602d6173164ba83fd85e` |
| SHA256 (decrypted) | `3883d374ba0736254a89e310b86f3c3769adcaed471b103b5c0a8a2f16cf5c8d` |

Full list: [Indicators.md](IOCs/Indicators.md) · [indicators.csv](IOCs/indicators.csv)

## 🗺️ MITRE ATT&CK Mapping

| Tactic | Technique |
|---|---|
| Command and Control | T1105 Ingress Tool Transfer |
| Command and Control | T1071.001 Web Protocols |
| Defense Evasion | T1036.008 Masquerade File Type |
| Defense Evasion | T1027.013 Encrypted/Encoded File |
| Discovery | T1082 System Information Discovery |
| Discovery | T1033 System Owner/User Discovery |
| Discovery | T1016 System Network Configuration Discovery |
| Credential Access | T1555.003 Credentials from Web Browsers |
| Credential Access | T1555 Credentials from Password Stores |
| Exfiltration | T1048.003 Exfiltration Over Unencrypted Non-C2 Protocol |

## 🛡️ Detection

| Rule set | Coverage | Tested |
|---|---|---|
| [Suricata](Detection/suricata.rules) | DNS IoC, fake PNG, payload header, SMTP subject, IP lookup | All 5 rules fired on this PCAP |
| [YARA](Detection/ztvfo.yar) | Encrypted payload and decrypted DLL | Both rules matched |

```bash
suricata -r 2023-01-Unit42-Wireshark-quiz.pcap -S Detection/suricata.rules -l logs -k none
yara Detection/ztvfo.yar Ztvfo.png
```

## 🚑 Response Recommendations

1. **Contain:** isolate the host and collect memory and disk images.
2. **Block:** add the malicious domains and IPs to firewall and proxy blocklists.
3. **Reset:** change all exposed passwords from a clean device, revoke sessions and enable MFA.
4. **Recover:** rebuild the host from a trusted image.
5. **Hunt:** search logs for other hosts contacting the same indicators.
6. **Harden:** block direct outbound SMTP from workstations.

## 🔁 Reproduce the Analysis

1. Get `2023-01-Unit42-Wireshark-quiz.pcap` from [Unit 42's Wireshark-quizzes repository](https://github.com/pan-unit42/Wireshark-quizzes), inside an isolated VM.
2. Apply these display filters in Wireshark:

```
http.request or tls.handshake.type eq 1
tcp.stream eq 0      # payload download
tcp.stream eq 2      # SMTP exfiltration
nbns or smb          # host name
```

3. Export the payload with **File → Export Objects → HTTP**.
4. Run `python3 Scripts/analyze_payload.py Ztvfo.png`. It decrypts in memory and never executes the sample.

## ⚠️ Limitations

- No endpoint telemetry, so the PCAP does not show the initial vector, the loader process or persistence. Unit 42 reports a malspam `.iso` attachment with an `.exe` loader, and an infection that restarts after reboot or logon.
- The decrypted DLL was not deobfuscated or executed.
- Family attribution relies on Unit 42 and the format of the exfiltration email.

## 🧰 Skills Demonstrated

`PCAP Analysis` `Wireshark` `HTTP / DNS / SMTP / TLS` `Static Analysis` `XOR Decryption` `Threat Intelligence` `IoC Extraction` `MITRE ATT&CK` `Suricata` `YARA` `Incident Reporting`

## 📚 References

- [Unit 42 Wireshark Quiz, January 2023](https://unit42.paloaltonetworks.com/january-wireshark-quiz/)
- [Unit 42 Quiz Answers](https://unit42.paloaltonetworks.com/january-wireshark-quiz-answers/)
- [Unit 42 IoC file for this infection](https://github.com/pan-unit42/tweets/blob/master/2023-01-05-IOCs-from-Agent-Tesla-variant-infection.txt)
- [MITRE ATT&CK](https://attack.mitre.org/)

## 👤 Author

**Murad Zahidov** · Cybersecurity student (Blue Team) · [GitHub](https://github.com/murad-zahidov)

---

> **Safety note:** this repository contains no PCAP and no malware sample. It is for educational and defensive purposes only.
