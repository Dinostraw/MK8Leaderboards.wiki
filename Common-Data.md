Special thanks to [Kinnay](https://github.com/kinnay) and [Rambo6Glaz](https://github.com/EpicUsername12) for helping to gather the below information.

When a request is made to the rankings server, common data is returned alongside the record information for each player in the response. This same structure can also be found embedded in both ghost data and MKTV replays. The common data is always 0xD4 (212) bytes in length. Below is the breakdown of its format; everything is in Big-Endian.

| Offset | Size |       Format       |      Description     |
| ------ | ---- | ------------------ | -------------------- |
| 0x00   | 0x04 | Magic              | Always `00 00 00 3F` |
| 0x04   | 0x04 | uint32             | Total wins           |
| 0x08   | 0x04 | uint32             | Total losses         |
| 0x0C   | 0x04 | float32            | Race Rating (VR)     |
| 0x10   | 0x04 | float32            | Battle Rating (BR)   |
| 0x14   | 0x5C | Mii Data Structure | [Embedded Mii Data](https://www.3dbrew.org/wiki/Mii#Mii_format) |
| 0x70   | 0x02 | Padding            | Always `00 00`       |
| 0x72   | 0x02 | XMODEM CRC-16      | Checksum (for all bytes in the embedded Mii Data and the two bytes of padding) |
| 0x74   | 0x01 | uint8              | [Country ID](https://github.com/Dinostraw/MK8Leaderboards/blob/master/mk8boards/mk8/countries.json) |
| 0x75   | 0x01 | uint8              | [Sub-region ID](https://github.com/Dinostraw/MK8Leaderboards/blob/master/mk8boards/mk8/countries.json) (State/Region/Prefecture/etc.) |
| 0x76   | 0x02 | uint16             | Unknown, but always either `00 00` or `FF FF` |
| 0x78   | 0x01 | uint8              | Country ID (unknown why it's repeated) |
| 0x79   | 0x01 | uint8              | Sub-region ID (unknown why it's repeated) |
| 0x7A   | 0x02 | Padding (?)        | Always `00 00`       |
| 0x7C   | 0x04 | uint32 (?)         | Unknown              |
| 0x80   | 0x04 | uint32 (?)         | Unknown              |
| 0x84   | 0x04 | uint8[]            | Cup Unlock Flags     |
| 0x88   | 0x01 | uint8              | Engine Class Unlock Flags |
| 0x89   | 0x08 | uint8[]            | Character Unlock Flags |
| 0x91   | 0x08 | uint8[]            | Vehicle Unlock Flags |
| 0x99   | 0x08 | uint8[]            | Tire Unlock Flags    |
| 0xA1   | 0x08 | uint8[]            | Glider Unlock Flags  |
| 0xA9   | 0x08 | Padding (?)        | Always zeros         |
| 0xB1   | 0x10 | uint8[]            | Stamp Unlock Flags   |
| 0xC1   | 0x03 | uint8[]            | Unknown Flags        |
| 0xC4   | 0x10 | UUIDv1             | Local Account ID     |
