> [!NOTE]
> *This page refers to how this file was formatted from Deluxe Version 1.0.0 to 1.7.2. For how this file is currently formatted in Version 2.0.0 and later, see [[Ghost List]].*

Exclusive to Mario Kart 8 Deluxe is a file called `ghostlist.dat`, which lists information about all of the player's current records as well as any downloaded ghosts. The information that is contained in these files is limited to just what is necessary to display on the ghost selection screen when previewing any particular ghost. This is different from how Mario Kart 8 for Wii U handles it, which appears to use the ghost's filename directly instead of an external file.

From Version 1.0.0 through 1.7.2 of the game, this file is always 0x2E48 bytes in length. This would later change in Version 2.0.0, where this file is now always 0x50C8 bytes in length. This is due to Version 2.0.0 coinciding with the release of the Booster Course Pass DLC, which added 48 newly remade tracks over the course of six waves. The file was reorganized to make room for ghosts set by the player on these new DLC tracks, so a majority of the offsets in Version 1.0.0 to 1.7.2 will be different when compared to those in Version 2.0.0 and onward. Though there doesn't seem to be a version number or indicator in the header info, the file size is perhaps enough to differentiate between different versions of this file.

**All data in this file is formatted as *Little-Endian.***

# Header
There is a 0x48-byte header at the start of the file. Below is information about this header portion.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 0x04 | File Type<br>The hex values are always `4C 47 54 43` (or `LGTC` when converting each byte to ASCII) |
| 0x04   | 0x04 | Game Version (?)<br>Unused on Deluxe; the hex values always consist of zeros |
| 0x08   | 0x04 | File Size (in bytes)<br>Always `0x2E48` |
| 0x0C   | 0x2C | Padding (?)<br>The hex values appear to always consist of zeros |
| 0x38   | 0x04 | CRC-32 Checksum (for all bytes from offset 0x48 till the end) |
| 0x3C   | 0x0C | Padding (?)<br>The hex values appear to always consist of zeros |

# Records
After the header (or in other words, starting at offset 0x48), the remaining data can currently be divided up into 128 sections. The last 32 of these sections are reserved for any ghosts which the player has downloaded. The remaining 96 sections are for each of the player's records. From Version 1.0.0 to 1.7.2, there are 48 tracks in the game, and a player may set a record in 150cc and 200cc for each track. Each of these sections is 0x5C bytes in length and corresponds to a specific ghost either downloaded or set by the player. If a player has not set a personal record on a specific track, then its corresponding section in the file will be unfilled. An unfilled section starts with `FF FF FF FF` and follows up with 0x58 bytes of zeros.

For the sake of brevity, each offset mentioned in this entire section (including all subsections) will be *relative* to the base offsets listed in the tables under the [Base Offsets](#base-offsets) section.

## General Info
| Offset | Size |  Type  | Description |
| ------ | ---- | ------ | ----------- |
| 0x00   | 4    | uint32 | Slot ID:<br><ul><li>For Personal Ghosts:<br>Simply subtract 0x10 from the track ID.</li><li>For Downloaded Ghosts:<ol><li>150cc: Hex form of the [Slot Number](#downloaded-ghosts) (ranges from `00` to `1F`).</li><li>200cc: Add 0x20 to the [Slot Number](#downloaded-ghosts) (ranges from `20` to `3F`).</li></ol></li></ul> |
| 0x04   | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, both Inklings, and Mii; defaults to `00` for all other characters |
| 0x05   | 1    | uint8  | [Mii Weight Class](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Used only by runs which use Mii; defaults to `00` for all other characters |
| 0x06   | 2    | uint16 | Padding (?)<br>The hex values appear to always be `00 00` |
| 0x08   | 2    | uint16 | Country ID<br>Stored in the *reverse order* of the [two-letter country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2#Officially_assigned_code_elements); defaults to `00 00` for accounts without any associated location data |
| 0x0A   | 2    | uint16 | Padding (?)<br>The hex values appear to always be `00 00` |
| 0x0C   | 4    | uint32 | Motion Controls Flag (indicated by the Wheel icon in-game)<br>`0`: No Substantial Motion Controls Usage<br>`1`: Substantial Motion Controls Usage|
| 0x10   | 4    | uint32 | [Track ID](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) |

## Character and Vehicle Combo
| Offset | Size |  Type  | Description |
| ------ | ---- | ------ | ----------- |
| 0x14   | 4    | uint32 | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 0x18   | 4    | uint32 | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 0x1C   | 4    | uint32 | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 0x20   | 4    | uint32 | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |

## Total Time and Lap Times
Despite the fact that the ghost data itself leaves room for a total of 10 laps, there is room for only 7 laps for each record in this file.

### Total Time
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x24   | 1    | uint8  | Minutes      |
| 0x25   | 1    | uint8  | Seconds      |
| 0x26   | 2    | uint16 | Milliseconds |

### Lap 1 Time
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x28   | 1    | uint8  | Minutes      |
| 0x29   | 1    | uint8  | Seconds      |
| 0x2A   | 2    | uint16 | Milliseconds |

### Lap 2 Time
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x2C   | 1    | uint8  | Minutes      |
| 0x2D   | 1    | uint8  | Seconds      |
| 0x2E   | 2    | uint16 | Milliseconds |

### Lap 3 Time
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x30   | 1    | uint8  | Minutes      |
| 0x31   | 1    | uint8  | Seconds      |
| 0x32   | 2    | uint16 | Milliseconds |

### Lap 4 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x34   | 1    | uint8  | Minutes      |
| 0x35   | 1    | uint8  | Seconds      |
| 0x36   | 2    | uint16 | Milliseconds |

### Lap 5 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x38   | 1    | uint8  | Minutes      |
| 0x39   | 1    | uint8  | Seconds      |
| 0x3A   | 2    | uint16 | Milliseconds |

### Lap 6 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x3C   | 1    | uint8  | Minutes      |
| 0x3D   | 1    | uint8  | Seconds      |
| 0x3E   | 2    | uint16 | Milliseconds |

### Lap 7 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size |  Type  | Description  |
| ------ | ---- | ------ | ------------ |
| 0x40   | 1    | uint8  | Minutes      |
| 0x41   | 1    | uint8  | Seconds      |
| 0x42   | 2    | uint16 | Milliseconds |

## Other Info
| Offset | Size |   Type   | Description  |
| ------ | ---- | -------- | ------------ |
| 0x44   | 0x14 | UTF-16[] | Player Name  |
| 0x58   | 0x04 | uint32   | Padding (?)<br>The hex values appear to always be `00 00 00 00` |

# Base Offsets
## Personal Ghosts
The bulk of this file is dedicated to each of the player's personal records and basic information from their corresponding ghost data. Each personal record for a given track on a given engine class (150cc or 200cc) has a specific base offset. If the player has not set a record for a given track on a given engine class, then the corresponding record (starting at the appropriate base offset) will remain unfilled until the player does. See the [Records](#Records) section above for more info.

Below are the *base offsets* for each track in each engine class.
|     Cup     |          Track          | Base Offset (150cc) | Base Offset (200cc) |
| ----------- | ----------------------- | ------------------- | ------------------- |
| Mushroom    | Mario Kart Stadium      | 0x043C              | 0x157C              |
| Mushroom    | Water Park              | 0x0498              | 0x15D8              |
| Mushroom    | Sweet Sweet Canyon      | 0x015C              | 0x129C              |
| Mushroom    | Thwomp Ruins            | 0x00A4              | 0x11E4              |
||||
| Flower      | Mario Circuit           | 0x0048              | 0x1188              |
| Flower      | Toad Harbor             | 0x0100              | 0x1240              |
| Flower      | Twisted Mansion         | 0x01B8              | 0x12F8              |
| Flower      | Shy Guy Falls           | 0x0214              | 0x1354              |
||||
| Star        | Sunshine Airport        | 0x03E0              | 0x1520              |
| Star        | Dolphin Shoals          | 0x04F4              | 0x1634              |
| Star        | Electrodrome            | 0x0384              | 0x14C4              |
| Star        | Mount Wario             | 0x0328              | 0x1468              |
||||
| Special     | Cloudtop Cruise         | 0x02CC              | 0x140C              |
| Special     | Bone-Dry Dunes          | 0x0270              | 0x13B0              |
| Special     | Bowser's Castle         | 0x0550              | 0x1690              |
| Special     | Rainbow Road            | 0x05AC              | 0x16EC              |
||||
| Shell       | Wii Moo Moo Meadows     | 0x0664              | 0x17A4              |
| Shell       | GBA Mario Circuit       | 0x0830              | 0x1970              |
| Shell       | DS Cheep Cheep Beach    | 0x0778              | 0x18B8              |
| Shell       | N64 Toad's Turnpike     | 0x071C              | 0x185C              |
||||
| Banana      | GCN Dry Dry Desert      | 0x09A0              | 0x1AE0              |
| Banana      | SNES Donut Plains 3     | 0x0944              | 0x1A84              |
| Banana      | N64 Royal Raceway       | 0x06C0              | 0x1800              |
| Banana      | 3DS DK Jungle           | 0x0608              | 0x1748              |
||||
| Leaf        | DS Wario Stadium        | 0x0B10              | 0x1C50              |
| Leaf        | GCN Sherbet Land        | 0x07D4              | 0x1914              |
| Leaf        | 3DS Music Park          | 0x088C              | 0x19CC              |
| Leaf        | N64 Yoshi Valley        | 0x0AB4              | 0x1BF4              |
||||
| Lightning   | DS Tick-Tock Clock      | 0x0A58              | 0x1B98              |
| Lightning   | 3DS Piranha Plant Slide | 0x09FC              | 0x1B3C              |
| Lightning   | Wii Grumble Volcano     | 0x08E8              | 0x1A28              |
| Lightning   | N64 Rainbow Road        | 0x0B6C              | 0x1CAC              |
||||
| Egg         | GCN Yoshi Circuit       | 0x0EA8              | 0x1FE8              |
| Egg         | Excitebike Arena        | 0x0D94              | 0x1ED4              |
| Egg         | Dragon Driftway         | 0x0C80              | 0x1DC0              |
| Egg         | Mute City               | 0x0C24              | 0x1D64              |
||||
| Triforce    | Wii Wario's Gold Mine   | 0x0F04              | 0x2044              |
| Triforce    | SNES Rainbow Road       | 0x0F60              | 0x20A0              |
| Triforce    | Ice Ice Outpost         | 0x0E4C              | 0x1F8C              |
| Triforce    | Hyrule Circuit          | 0x0CDC              | 0x1E1C              |
||||
| Crossing    | GCN Baby Park           | 0x1074              | 0x21B4              |
| Crossing    | GBA Cheese Land         | 0x10D0              | 0x2210              |
| Crossing    | Wild Woods              | 0x0DF0              | 0x1F30              |
| Crossing    | Animal Crossing         | 0x0D38              | 0x1E78              |
||||
| Bell        | 3DS Neo Bowser City     | 0x1018              | 0x2158              |
| Bell        | GBA Ribbon Road         | 0x0FBC              | 0x20FC              |
| Bell        | Super Bell Subway       | 0x0BC8              | 0x1D08              |
| Bell        | Big Blue                | 0x112C              | 0x226C              |


## Downloaded Ghosts
A player may download only 4 ghosts per engine class per track. This is a result of a UI limitation that exists on both Mario Kart 8 for Wii U and Mario Kart 8 Deluxe. If there are more than 6 ghosts per engine class per track, then when attempting to play said track on said engine class in Time Trials, the game will freeze upon selecting the track and attempting to load the ghost selection screen. Since the staff ghost and personal record count towards this limit, the game restricts the player to just 4 downloaded ghosts per engine class per track so that this max limit of 6 is never violated.

In all versions of the game, there are 32 fully functional download slots within the file. Despite that, from Version 1.0.0 to 1.7.2, it was possible to download up to just 16 ghosts in total when playing the game normally. As a result, only the first 16 download slots were actually utilized, whereas the remaining 16 went completely unused by the game under normal circumstances. However, since these 16 unused download slots were still fully functional, it is possible to manually inject data into these slots, allowing for up to 32 downloaded ghosts even in these versions. This would eventually change in Version 2.1.0, where the player may finally download up to 32 ghosts in total.

Below are the *base offsets* for each of the downloaded ghosts.
| Ghost Slot | Base Offset |
| ---------- | ----------- |
| 0          | 0x22C8      |
| 1          | 0x2324      |
| 2          | 0x2380      |
| 3          | 0x23DC      |
| 4          | 0x2438      |
| 5          | 0x2494      |
| 6          | 0x24F0      |
| 7          | 0x254C      |
| 8          | 0x25A8      |
| 9          | 0x2604      |
| 10         | 0x2660      |
| 11         | 0x26BC      |
| 12         | 0x2718      |
| 13         | 0x2774      |
| 14         | 0x27D0      |
| 15         | 0x282C      |
| 16         | 0x2888      |
| 17         | 0x28E4      |
| 18         | 0x2940      |
| 19         | 0x299C      |
| 20         | 0x29F8      |
| 21         | 0x2A54      |
| 22         | 0x2AB0      |
| 23         | 0x2B0C      |
| 24         | 0x2B68      |
| 25         | 0x2BC4      |
| 26         | 0x2C20      |
| 27         | 0x2C7C      |
| 28         | 0x2CD8      |
| 29         | 0x2D34      |
| 30         | 0x2D90      |
| 31         | 0x2DEC      |