Exclusive to Mario Kart 8 Deluxe is a file called `ghostlist.dat`, which lists information about all of the player's current records as well as any downloaded ghosts. The information that is contained in these files is limited to just what is necessary to display on the ghost selection screen when previewing any particular ghost. This is different from how Mario Kart 8 for Wii U handles it, which appears to use the ghost's filename directly instead of an external file.

**All data in this file is formatted as *Little-Endian.***

# Header
There is a 0x48-byte header at the start of the file. Below is information about this header portion.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 0x04 | File Type<br>The hex values are always `4C 47 54 43` (or `LGTC` when converting each byte to ASCII) |
| 0x04   | 0x04 | Padding (?)<br>The hex values appear to always be `00 00 00 00` |
| 0x08   | 0x04 | File Size (in bytes) |
| 0x0C   | 0x2C | Padding (?)<br>The hex values appear to always consist of zeros |
| 0x38   | 0x04 | CRC-32 Checksum (for all bytes from offset 0x48 till the end) |
| 0x3C   | 0x0C | Padding (?)<br>The hex values appear to always consist of zeros |

# Records
After the header (or in other words, starting at offset 0x48), the remaining data can currently be divided up into 128 sections. 16 of these sections are reserved for any ghosts which the player has downloaded. The remaining 112 sections are for each of the player's records. There are currently 56 tracks in the game, and a player may set a record in 150cc and 200cc for each track. Each of these sections is 0x5C bytes in length and corresponds to a specific ghost either downloaded or set by the player. If a player has not set a personal record on a specific track, then its corresponding section in the file will be unfilled. An unfilled section starts with `FF FF FF FF` and follows up with 0x58 bytes of zeros. For the sake of brevity, each offset mentioned in this entire section (including all subsections) will be *relative* to the base offsets listed in the tables under the [Base Offsets](#Base-Offsets) section.
## General Info
| Offset | Size |  Type  | Description |
| ------ | ---- | ------ | ----------- |
| 0x00   | 4    | uint32 | Modified Track ID (takes one of two forms):<ol><li>If the track is one of the 48 base-game tracks, then simply subtract 0x10 from the track ID.</li><li>If the track is one of the new DLC tracks, subtract 0x1B from the track ID instead.</li></ol> |
| 0x04   | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, both Inklings, Link (?), and Mii; defaults to `00` for all other characters |
| 0x05   | 1    | uint8  | [Mii Weight Class](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Used only by runs which use Mii; defaults to `00` for all other characters |
| 0x06   | 2    | uint16 | Padding (?)<br>The hex values appear to always be `00 00` |
| 0x08   | 4    | uint32 | Padding (?)<br>The hex values appear to always be `00 00 00 00` |
| 0x0C   | 4    | uint32 | Motion Controls Flag<br>`0`: No Substantial Motion Controls Usage<br>`1`: Substantial Motion Controls Usage|
| 0x10   | 4    | uint32 | Track ID<br>Reference the [Base-Game Track IDs](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) and [DLC Track IDs](https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs) by clicking the appropriate links. |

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
## Downloaded Ghosts
A player may download only 4 ghosts per track and may not download more than 16 ghosts in total. Given that there are currently 56 tracks in the game and two engine classes to choose from in Time Trials (giving 112 categories in total), this limitation is quite harsh. The current limitation makes it so that one may download only a single ghost for every 7 categories, and this ratio will only continue to get worse if the limit isn't raised to any capacity. Despite this, there unfortunately aren't any indications that this limitation will be either lifted or relaxed at all. Below are the *base offsets* for each of the downloaded ghosts. (*They are currently unverified and may be incorrect.*)
| Ghost Slot | Base Offset |
| ---------- | ----------- |
| 0          | 0x22C8 (?)  |
| 1          | 0x2324 (?)  |
| 2          | 0x2380 (?)  |
| 3          | 0x23DC (?)  |
| 4          | 0x2438 (?)  |
| 5          | 0x2494 (?)  |
| 6          | 0x24F0 (?)  |
| 7          | 0x254C (?)  |
| 8          | 0x25A8 (?)  |
| 9          | 0x2604 (?)  |
| 10         | 0x2660 (?)  |
| 11         | 0x26BC (?)  |
| 12         | 0x2718 (?)  |
| 13         | 0x2774 (?)  |
| 14         | 0x27D0 (?)  |
| 15         | 0x282C (?)  |

## Personal Ghosts
The bulk of this file is dedicated to each of the player's personal records and basic information from their corresponding ghost data. Each personal record for a given track on a given engine class (150cc or 200cc) has a specific base offset. If the player has not set a record for a given track on a given engine class, then the corresponding record (starting at the appropriate base offset) will remain unfilled until the player does. See the [Records](#Records) section above for more info. Below are the *base offsets* for each track in each engine class. (*The ones for the new DLC tracks are unverified and may be incorrect.*)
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
||||
| Golden Dash | Tour Paris Promenade    | 0x2888 (?)          | 0x2B68 (?)          |
| Golden Dash | 3DS Toad Circuit        | 0x28E4 (?)          | 0x2BC4 (?)          |
| Golden Dash | N64 Choco Mountain      | 0x2940 (?)          | 0x2C20 (?)          |
| Golden Dash | Wii Coconut Mall        | 0x299C (?)          | 0x2C7C (?)          |
|||||
| Lucky Cat   | Tour Tokyo Blur         | 0x29F8 (?)          | 0x2CD8 (?)          |
| Lucky Cat   | DS Shroom Ridge         | 0x2A54 (?)          | 0x2D34 (?)          |
| Lucky Cat   | GBA Sky Garden          | 0x2AB0 (?)          | 0x2D90 (?)          |
| Lucky Cat   | Tour Ninja Hideaway     | 0x2B0C (?)          | 0x2DEC (?)          |