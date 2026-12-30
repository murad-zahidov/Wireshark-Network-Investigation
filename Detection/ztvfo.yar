rule LAB_Ztvfo_Encrypted_Payload
{
    meta:
        description = "XOR-encrypted .NET payload served as Ztvfo.png"
        sha256 = "90d977ca0a3331d78005912d2b191d26e33fa2c6ef17602d6173164ba83fd85e"
    strings:
        $head = { 1E 3C F8 64 69 6B 70 6B }
        $key  = "Sfhdjkpkowgnpcgoshb"
    condition:
        $head at 0 and $key
}

rule LAB_Gdbtshcw_Decrypted_DLL
{
    meta:
        description = "Decrypted .NET DLL (Gdbtshcw.dll)"
        sha256 = "3883d374ba0736254a89e310b86f3c3769adcaed471b103b5c0a8a2f16cf5c8d"
    strings:
        $name = "Gdbtshcw" ascii wide
    condition:
        uint16(0) == 0x5A4D and $name
}
