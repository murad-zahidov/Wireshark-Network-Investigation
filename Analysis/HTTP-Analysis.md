# HTTP Analysis

## Request

```
GET /sav/Ztvfo.png HTTP/1.1
Host: savory.com.bd
Connection: Keep-Alive
```

![HTTP stream](../Evidence/Screenshots/07-http-stream.png)

## Red flags

- No `User-Agent` header, which is unusual for a browser.
- The server declares `Content-Type: image/png`, but the body is not a PNG.
- Plain HTTP on port 80.

## Object extraction

Exported with **File → Export Objects → HTTP**. The exported size (664,576 bytes) equals `Content-Length`, so the object is complete.

![Export object](../Evidence/Screenshots/08-export-http-object.png)
