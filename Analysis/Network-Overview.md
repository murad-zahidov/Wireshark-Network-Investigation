# Network Overview

| Property | Value |
|---|---|
| Capture | `2023-01-Unit42-Wireshark-quiz.pcap` |
| SHA256 | `204e689582e37a0a4164687dacbbc3fd0765e627b2a1bee0f7df744cc19f639d` |
| Packets | 1,049 |
| Window (UTC) | 2023-01-05 22:51:00 to 22:56:02 |

![PCAP hash](../Evidence/Screenshots/01-pcap-sha256.png)
![Packet list](../Evidence/Screenshots/02-packet-list.png)

## Protocols

The single HTTP object accounts for about 74% of all bytes. SMTP from a workstation also stands out.

![Protocol hierarchy](../Evidence/Screenshots/03-protocol-hierarchy.png)

## Endpoints and Conversations

The largest TCP conversation is with `45.56.99.101:80`: about 698 kB, of which 691 kB travels to the victim.

![Endpoints](../Evidence/Screenshots/04-endpoints.png)
![TCP conversations](../Evidence/Screenshots/05-tcp-conversations.png)

## DNS

![DNS](../Evidence/Screenshots/06-dns.png)

| Domain | Assessment |
|---|---|
| `savory.com.bd` | Payload host |
| `api.ipify.org` | Legitimate service, abused for public IP lookup |
| `mail.transgear.in` | Exfiltration server |
| `wpad`, `msftncsi`, Microsoft domains | Appear to be normal Windows background traffic |
