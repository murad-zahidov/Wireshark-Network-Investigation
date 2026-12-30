# SMTP Analysis

![SMTP packets](../Evidence/Screenshots/14-smtp-packets.png)
![SMTP stream](../Evidence/Screenshots/15-smtp-stream.png)

## Session

| Field | Value |
|---|---|
| Server | `mail.transgear.in` / `204.11.58.28:587` |
| Sender and AUTH account | `marketing@transgear.in` |
| Recipient | `zaritkt@arhitektondizajn.com` |
| Subject | `PW_windows11user/DESKTOP-WIN11PC` |
| Encryption | None, although the server offered `STARTTLS` |

## Stolen data

System details (time, user, host name, OS, CPU, RAM, public IP) and 8 credential entries:

| Application | Entries | Targets |
|---|---|---|
| Thunderbird | 2 | IMAP and SMTP for `mail.windows11users.com` |
| Edge Chromium | 6 | Webmail, Coca-Cola login, LinkedIn, Amazon, Target, NYTimes |

Passwords are deliberately left out. Unit 42 states that the credentials are fake lab data.
