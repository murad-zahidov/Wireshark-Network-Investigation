# Payload Analysis

## 1. Hashes

| Algorithm | Encrypted `Ztvfo.png` |
|---|---|
| MD5 | `b559c03278a6148404bcf3cd89656848` |
| SHA1 | `aaaad89801568b12106b8e3b6c0416c36710107a` |
| SHA256 | `90d977ca0a3331d78005912d2b191d26e33fa2c6ef17602d6173164ba83fd85e` |

![SHA256](../Evidence/Screenshots/09-payload-sha256.png)

## 2. VirusTotal (checked 2026-12-29)

12 of 62 engines flagged the file. First submission: 2023-01-06 01:44:49 UTC, about three hours after the capture. Encryption hides the content from engines, which may explain the low count.

![Detection](../Evidence/Screenshots/10-virustotal-detection.png)
![Details](../Evidence/Screenshots/11-virustotal-details.png)

## 3. Static analysis

The file starts with `1E 3C F8 64 69 6B 70 6B` instead of the PNG signature.

![Bytes](../Evidence/Screenshots/12-payload-bytes.png)

XOR against the PNG signature gives no meaningful key, so the PNG assumption was wrong.

![XOR test](../Evidence/Screenshots/13-png-xor-test.png)

## 4. Finding the key

The string `Sfhdjkpkowgnpcgoshb` repeats throughout the data. Executables contain long runs of `0x00`, and `0x00 XOR key = key`, so those runs expose the key. Byte-coincidence analysis confirms a period of 19.

```
1E 3C  XOR  53 66 ("Sf")  =  4D 5A ("MZ")
```

Script: [analyze_payload.py](../Scripts/analyze_payload.py)

## 5. Decrypted file

| Property | Value |
|---|---|
| Type | PE32 DLL, .NET assembly |
| Internal name | `Gdbtshcw.dll` |
| Compile time | 2023-01-05 03:36:05 UTC |
| `.text` entropy | 7.17 |
| MD5 | `2579fae29cf9aeb9ee3e64313acf8b8d` |
| SHA1 | `c22f646bf95c657518c6770a076f9217bc967d10` |
| SHA256 | `3883d374ba0736254a89e310b86f3c3769adcaed471b103b5c0a8a2f16cf5c8d` |

- The compile time is 99 seconds before the server's `Last-Modified` value (03:37:44 GMT). Compile timestamps can be forged.
- Random class names, high entropy and strings such as `is tampered.` point to obfuscation, possibly .NET Reactor.
