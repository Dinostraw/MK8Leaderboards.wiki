When a request is made to the rankings server, common data is returned alongside the record information for each player in the response. This same structure can also be found embedded in both ghost data and MKTV replays. The common data is always 0xD0 (208) bytes in length. Below is the breakdown of its format; everything is in Little-Endian.

| Offset | Size |       Format       |      Description     |
| ------ | ---- | ------------------ | -------------------- |
| 0x00   | 0x04 | uint32             | Account Flags<br>Assume a bit-order of LSB to MSB:<br><ul><li>Bit 00: Has Mii (necessary to be considered valid)<li>Bit 01: Is sharing subregion<li>Bit 02: Is sharing country<li>Bit 03: Is sharing subregion (repeat?)<li>Bit 04: Is persistent account<li>Bit 05: Has account UUID<li>Bits 06-31: Padding<ul>|
| 0x04   | 0x04 | uint32             | Total Wins           |
| 0x08   | 0x04 | uint32             | Total Losses         |
| 0x0C   | 0x04 | float32            | Race Rating (VR)     |
| 0x10   | 0x04 | float32            | Battle Rating (BR)   |
| 0x14   | 0x58 | Mii Data Structure | [Embedded Mii Data](https://github.com/kinnay/NintendoClients/wiki/Mii-Data-%28Switch%29) |
| 0x6C   | 0x04 | Padding (?)        | Always zeros         |
| 0x70   | 0x02 | uint16             | Country ID<br>Stored in the *reverse order* of the [two-letter country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2#Officially_assigned_code_elements); defaults to `00 00` for accounts without any associated location data |
| 0x72   | 0x01 | uint8              | Subregion ID (repeated?)<br>Always `0`|
| 0x73   | 0x01 | uint8              | Unknown, but always `0xFF` |
| 0x74   | 0x02 | uint16             | Unknown              |
| 0x76   | 0x01 | uint8              | Subregion ID<br>Always `0`|
| 0x77   | 0x01 | uint8              | Unknown, but always `0`|
| 0x78   | 0x04 | int32              | System Region<br>Unused; always `0` |
| 0x7C   | 0x04 | int32              | System Language<br>`00`: ja-JP<br>`01`: en-US<br>`02`: fr-EU<br>`03`: de-EU<br>`04`: it-EU<br>`05`: es-EU<br>`06`: nl-EU<br>`07`: pt-EU<br>`08`: ru-EU<br>`09`: en-EU<br>`10`: fr-US<br>`11`: es-US<br>`12`: zh-CN<br>`13`: zh-TW (?)<br>`14`: ko-KR (?)|
| 0x80   | 0x04 | uint8[]            | Cup Unlock Flags     |
| 0x84   | 0x01 | uint8              | Engine Class Unlock Flags |
| 0x85   | 0x08 | uint8[]            | Character Unlock Flags |
| 0x8D   | 0x08 | uint8[]            | Vehicle Unlock Flags |
| 0x95   | 0x08 | uint8[]            | Tire Unlock Flags    |
| 0x9D   | 0x08 | uint8[]            | Glider Unlock Flags  |
| 0xA5   | 0x08 | Padding (?)        | Always zeros         |
| 0xAD   | 0x10 | uint8[]            | Stamp Unlock Flags   |
| 0xBD   | 0x02 | uint8[]            | DLC Pack Unlock Flags |
| 0xBF   | 0x01 | uint8              | Unknown, but always `0xFF` |
| 0xC0   | 0x10 | [GUIDv1](https://devblogs.microsoft.com/oldnewthing/20220928-00/?p=107221) | Local Account ID<br>The only difference between a GUID and a UUID is that Microsoft made some of the fields little-endian instead of big-endian as specified by RFC [4122](https://datatracker.ietf.org/doc/html/rfc4122#section-4.1.2) and [9562](https://datatracker.ietf.org/doc/html/rfc9562#name-uuid-version-1) |
