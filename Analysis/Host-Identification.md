# Host Identification

All values come from network traffic. No disk or memory forensics was performed.

| Property | Value | Source |
|---|---|---|
| Internal IP | `192.168.1.27` | IP headers |
| MAC address | `bc:ea:fa:22:74:fb` | Ethernet headers |
| Host name | `DESKTOP-WIN11PC` | SMTP `EHLO` |
| User name | `windows11user` | Exfiltration email |
| Public IP | `173.66.46.112` | SMTP server banner and email |
| Operating system | Microsoft Windows 11 Pro | Exfiltration email |
| CPU | Intel Core i5-13600K | Exfiltration email |
| RAM | 32 GB | Exfiltration email |

## What endpoint evidence would add

- The process that downloaded and decrypted the payload (Sysmon Event ID 1 and 3).
- Persistence: Run keys, scheduled tasks, Startup folder.
- The initial infection vector, such as an email attachment.
