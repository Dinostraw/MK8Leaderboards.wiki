When a request is made to the rankings server, common data is returned alongside the record information for each player in the response. The common data is always 0xD4 (212) bytes in length. Most of the common data format is unknown. Below is the breakdown of the common data format.

| Offset | Size |       Format       |      Description     |
| ------ | ---- | ------------------ | -------------------- |
| 0x00   | 0x04 | Magic              | Always `00 00 00 3F` |
| 0x04   | 0x10 | Unknown            | Unknown              |
| 0x14   | 0x5C | Mii Data Structure | [Embedded Mii Data](https://www.3dbrew.org/wiki/Mii#Mii_format) |
| 0x70   | 0x02 | Padding            | Always `00 00`       |
| 0x72   | 0x02 | XMODEM CRC-16      | Checksum (for all bytes in the embedded Mii Data and the two bytes of padding) |
| 0x74   | 0x01 | uint8              | [Country ID](https://github.com/Dinostraw/MK8Leaderboards/blob/master/mk8boards/mk8/countries.json) |
| 0x75   | 0x01 | uint8              | [Sub-region ID](https://github.com/Dinostraw/MK8Leaderboards/blob/master/mk8boards/mk8/countries.json) (State/Region/Prefecture/etc.) |
| 0x76   | 0x02 | uint16             | Unknown, but the hex values are always `FF FF` |
| 0x78   | 0x01 | uint8              | Country ID (unknown why it's repeated) |
| 0x79   | 0x01 | uint8              | Sub-region ID (unknown why it's repeated) |
| 0x7A   | 0x02 | Padding (?)        | Always `00 00`       |
| 0x7C   | 0x04 | uint32 (?)         | Unknown              |
| 0x80   | 0x04 | uint32 (?)         | Unknown              |
| 0x84   | 0x0E | Unknown            | Unknown, but the hex values are always the following:<br>`FF 0F 00 00 1F FF 0F BF F4 1F 00 00 00 FF` |
| 0x92   | 0x02 | uint16 (?)         | Unknown              |
| 0x94   | 0x06 | Unknown            | Unknown, but the hex values are always `FF 79 00 00 00 FF` |
| 0x9A   | 0x02 | uint16 (?)         | Unknown              |
| 0x9C   | 0x16 | Unknown            | Unknown, but the hex values are always the following:<br>`00 00 00 00 00 FF 3F 00 00 00 00 00 00 00 00 00 00 00 00 00 00 FF` |
| 0xB2   | 0x0A | Unknown            | Unknown              |
| 0xBC   | 0x08 | Unknown            | Unknown, but the hex values are always `FF 0F 00 00 00 1F 00 FF` |
| 0xC4   | 0x10 | Unknown            | Unknown              |