Exclusive to Mario Kart 8 Deluxe is a file called `ghostlist.dat`, which lists information about all of the player's current records as well as any downloaded ghosts. The information that is contained in these files is limited to just what is necessary to display on the ghost selection screen when previewing any particular ghost. This is different from how Mario Kart 8 for Wii U handles it, which appears to use the ghost's filename directly instead of an external file.

From Version 1.0.0 through 1.7.2 of the game, this file is always 0x2E48 bytes in length. Starting with Version 2.0.0, this file is now always 0x50C8 bytes in length. This is due to Version 2.0.0 coinciding with the release of the Booster Course Pass DLC, which will add 48 newly remade tracks to the game. The file was reorganized to make room for ghosts set by the player on these new DLC tracks, so a majority of the offsets in this file will be different earlier versions of the game and Version 2.0.0 onward. Though there doesn't seem to be a version number or indicator in the header info, the file size is perhaps enough to differentiate between different versions of this file.

**All data in this file is formatted as *Little-Endian.***

# Header
There is a 0x48-byte header at the start of the file. Below is information about this header portion.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 0x04 | File Type<br>The hex values are always `4C 47 54 43` (or `LGTC` when converting each byte to ASCII) |
| 0x04   | 0x04 | Game Version (?)<br>Unused on Deluxe; the hex values always consist of zeros |
| 0x08   | 0x04 | File Size (in bytes) |
| 0x0C   | 0x2C | Padding (?)<br>The hex values appear to always consist of zeros |
| 0x38   | 0x04 | CRC-32 Checksum (for all bytes from offset 0x48 till the end) |
| 0x3C   | 0x0C | Padding (?)<br>The hex values appear to always consist of zeros |

# Records
After the header (or in other words, starting at offset 0x48), the remaining data can currently be divided up into 224 sections. 32 of these sections are reserved for any ghosts which the player has downloaded. The remaining 192 sections are for each of the player's records. There are currently 88 tracks in the game (with there eventually being 96 tracks by the end of 2023), and a player may set a record in 150cc and 200cc for each track. Each of these sections is 0x5C bytes in length and corresponds to a specific ghost either downloaded or set by the player. If a player has not set a personal record on a specific track, then its corresponding section in the file will be unfilled.

An *unfilled* section always starts with `FF FF FF FF`. From there it takes one of two forms depending on whether the unfilled section corresponds to a personal ghost for a DLC track that has not yet been purchased or if it corresponds to anything else.
1. For personal ghost entries on *unpurchased* DLC tracks (?):<br>After the initial `FF FF FF FF`, it follows up with 0x0C bytes of zeros, then 0x14 bytes of `FF`, and then finally 0x38 more bytes of zeros.
2. For all other entries:<br>After the initial `FF FF FF FF`, it follows up with 0x58 bytes of zeros.

For the sake of brevity, each offset mentioned in this entire section (including all subsections) will be *relative* to the base offsets listed in the tables under the [Base Offsets](#base-offsets) section.

## General Info
| Offset | Size |  Type  | Description |
| ------ | ---- | ------ | ----------- |
| 0x00   | 4    | uint32 | Slot ID:<br><ul><li>For Personal Ghosts:<ol><li>If the track is one of the 48 base-game tracks, then simply subtract 0x10 from the track ID.</li><li>If the track is one of the new DLC tracks, subtract 0x1B from the track ID instead.</li></ol></li><li>For Downloaded Ghosts:<ol><li>150cc: Hex form of the [Slot Number](#downloaded-ghosts) (ranges from `00` to `1F`).</li><li>200cc: Add 0x20 to the [Slot Number](#downloaded-ghosts) (ranges from `20` to `3F`).</li></ol></li></ul> |
| 0x04   | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, both Inklings, and Mii; defaults to `00` for all other characters |
| 0x05   | 1    | uint8  | [Mii Weight Class](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Used only by runs which use Mii; defaults to `00` for all other characters |
| 0x06   | 2    | uint16 | Padding (?)<br>The hex values appear to always be `00 00` |
| 0x08   | 2    | uint16 | Country ID<br>Stored in the *reverse order* of the [two-letter country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2#Officially_assigned_code_elements); defaults to `00 00` for accounts without any associated location data |
| 0x0A   | 2    | uint16 | Padding (?)<br>The hex values appear to always be `00 00` |
| 0x0C   | 4    | uint32 | Motion Controls Flag (indicated by the Wheel icon in-game)<br>`0`: No Substantial Motion Controls Usage<br>`1`: Substantial Motion Controls Usage|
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
**Please note that all subsequent offsets listed in this section assume that the game is on Version 2.0.0 or later.** Each subsection will also indicate how to properly adjust the offsets in this file for versions of the game prior to the Version 2.0.0 update.

## Downloaded Ghosts
A player may download only 4 ghosts per engine class per track. This is a result of a UI limitation that exists on both Mario Kart 8 for Wii U and Mario Kart 8 Deluxe. If there are more than 6 ghosts per engine class per track, then when attempting to player that given track on that given engine class in Time Trials, the game will freeze upon selecting the track and attempting to load the ghost selection screen. Since the staff ghost and person record count towards this limit, the game restricts the player to just 4 downloaded ghosts per engine class per track so that this max limit of 6 is never violated.

In all versions of the game, there are 32 fully functional download slots within the file. However, **only as of Version 2.1.0 and later may the player download up to 32 ghosts in total.** Prior to this version, it was possible to download up to just 16 ghosts in total when playing the game normally. As a result, in all versions of the game prior to Version 2.1.0, only the first 16 download slots were actually utilized, whereas the remaining 16 went completely unused by the game under normal circumstances. However, since these 16 unused download slots were still fully functional, it is possible to manually inject data into these slots, allowing for up to 32 downloaded ghosts even in these older versions.

Below are the *base offsets* for each of the downloaded ghosts as of Version 2.0.0 and onward. For versions of the game earlier than this, subtract 0x2280 from each of the offsets below.
| Ghost Slot | Base Offset |
| ---------- | ----------- |
| 0          | 0x4548      |
| 1          | 0x45A4      |
| 2          | 0x4600      |
| 3          | 0x465C      |
| 4          | 0x46B8      |
| 5          | 0x4714      |
| 6          | 0x4770      |
| 7          | 0x47CC      |
| 8          | 0x4828      |
| 9          | 0x4884      |
| 10         | 0x48E0      |
| 11         | 0x493C      |
| 12         | 0x4998      |
| 13         | 0x49F4      |
| 14         | 0x4A50      |
| 15         | 0x4AAC      |
| 16         | 0x4B08      |
| 17         | 0x4B64      |
| 18         | 0x4BC0      |
| 19         | 0x4C1C      |
| 20         | 0x4C78      |
| 21         | 0x4CD4      |
| 22         | 0x4D30      |
| 23         | 0x4D8C      |
| 24         | 0x4DE8      |
| 25         | 0x4E44      |
| 26         | 0x4EA0      |
| 27         | 0x4EFC      |
| 28         | 0x4F58      |
| 29         | 0x4FB4      |
| 30         | 0x5010      |
| 31         | 0x506C      |


## Personal Ghosts
The bulk of this file is dedicated to each of the player's personal records and basic information from their corresponding ghost data. Each personal record for a given track on a given engine class (150cc or 200cc) has a specific base offset. If the player has not set a record for a given track on a given engine class, then the corresponding record (starting at the appropriate base offset) will remain unfilled until the player does. See the [Records](#Records) section above for more info. Below are the *base offsets* for each track in each engine class. (*The ones for the new DLC tracks are unverified and may be incorrect.*)

### Base-Game Tracks
These tracks were included in Mario Kart 8 Deluxe's initial release and are thus included in all versions of the game. The offsets below are for Version 2.0.0 and later. For versions of the game earlier than this, the 150cc Base Offsets are identical, so no adjustments are necessary for those offsets. However, in order to get the 200cc Base Offsets for this file in earlier versions of the game, subtract 0x1140 from each offset.
|     Cup     |          Track          | Base Offset (150cc) | Base Offset (200cc) |
| ----------- | ----------------------- | ------------------- | ------------------- |
| Mushroom    | Mario Kart Stadium      | 0x043C              | 0x26BC              |
| Mushroom    | Water Park              | 0x0498              | 0x2718              |
| Mushroom    | Sweet Sweet Canyon      | 0x015C              | 0x23DC              |
| Mushroom    | Thwomp Ruins            | 0x00A4              | 0x2324              |
||||
| Flower      | Mario Circuit           | 0x0048              | 0x22C8              |
| Flower      | Toad Harbor             | 0x0100              | 0x2380              |
| Flower      | Twisted Mansion         | 0x01B8              | 0x2438              |
| Flower      | Shy Guy Falls           | 0x0214              | 0x2494              |
||||
| Star        | Sunshine Airport        | 0x03E0              | 0x2660              |
| Star        | Dolphin Shoals          | 0x04F4              | 0x2774              |
| Star        | Electrodrome            | 0x0384              | 0x2604              |
| Star        | Mount Wario             | 0x0328              | 0x25A8              |
||||
| Special     | Cloudtop Cruise         | 0x02CC              | 0x254C              |
| Special     | Bone-Dry Dunes          | 0x0270              | 0x24F0              |
| Special     | Bowser's Castle         | 0x0550              | 0x27D0              |
| Special     | Rainbow Road            | 0x05AC              | 0x282C              |
||||
| Shell       | Wii Moo Moo Meadows     | 0x0664              | 0x28E4              |
| Shell       | GBA Mario Circuit       | 0x0830              | 0x2AB0              |
| Shell       | DS Cheep Cheep Beach    | 0x0778              | 0x29F8              |
| Shell       | N64 Toad's Turnpike     | 0x071C              | 0x299C              |
||||
| Banana      | GCN Dry Dry Desert      | 0x09A0              | 0x2C20              |
| Banana      | SNES Donut Plains 3     | 0x0944              | 0x2BC4              |
| Banana      | N64 Royal Raceway       | 0x06C0              | 0x2940              |
| Banana      | 3DS DK Jungle           | 0x0608              | 0x2888              |
||||
| Leaf        | DS Wario Stadium        | 0x0B10              | 0x2D90              |
| Leaf        | GCN Sherbet Land        | 0x07D4              | 0x2A54              |
| Leaf        | 3DS Music Park          | 0x088C              | 0x2B0C              |
| Leaf        | N64 Yoshi Valley        | 0x0AB4              | 0x2D34              |
||||
| Lightning   | DS Tick-Tock Clock      | 0x0A58              | 0x2CD8              |
| Lightning   | 3DS Piranha Plant Slide | 0x09FC              | 0x2C7C              |
| Lightning   | Wii Grumble Volcano     | 0x08E8              | 0x2B68              |
| Lightning   | N64 Rainbow Road        | 0x0B6C              | 0x2DEC              |
||||
| Egg         | GCN Yoshi Circuit       | 0x0EA8              | 0x3128              |
| Egg         | Excitebike Arena        | 0x0D94              | 0x3014              |
| Egg         | Dragon Driftway         | 0x0C80              | 0x2F00              |
| Egg         | Mute City               | 0x0C24              | 0x2EA4              |
||||
| Triforce    | Wii Wario's Gold Mine   | 0x0F04              | 0x3184              |
| Triforce    | SNES Rainbow Road       | 0x0F60              | 0x31E0              |
| Triforce    | Ice Ice Outpost         | 0x0E4C              | 0x30CC              |
| Triforce    | Hyrule Circuit          | 0x0CDC              | 0x2F5C              |
||||
| Crossing    | GCN Baby Park           | 0x1074              | 0x32F4              |
| Crossing    | GBA Cheese Land         | 0x10D0              | 0x3350              |
| Crossing    | Wild Woods              | 0x0DF0              | 0x3070              |
| Crossing    | Animal Crossing         | 0x0D38              | 0x2FB8              |
||||
| Bell        | 3DS Neo Bowser City     | 0x1018              | 0x3298              |
| Bell        | GBA Ribbon Road         | 0x0FBC              | 0x323C              |
| Bell        | Super Bell Subway       | 0x0BC8              | 0x2E48              |
| Bell        | Big Blue                | 0x112C              | 0x33AC              |

### Booster Course Pass Tracks
The release of the Booster Course Pass coincided with the release of Version 2.0.0 of the game. As such, the *base offsets* for the courses listed below were introduced in Version 2.0.0 and thus *do not exist in earlier versions of the game*. As of Version 2.4.0, only 40 courses have been released, so the remaining 16 offsets below are simply unused until the final wave of the DLC is released in the future.
|     Cup     |           Track           | Base Offset (150cc) | Base Offset (200cc) |
| ----------- | ------------------------- | ------------------- | ------------------- |
| Golden Dash | Tour Paris Promenade      | 0x1188 (?)          | 0x3408 (?)          |
| Golden Dash | 3DS Toad Circuit          | 0x11E4 (?)          | 0x3464 (?)          |
| Golden Dash | N64 Choco Mountain        | 0x1240 (?)          | 0x34C0              |
| Golden Dash | Wii Coconut Mall          | 0x129C (?)          | 0x351C (?)          |
||||
| Lucky Cat   | Tour Tokyo Blur           | 0x12F8 (?)          | 0x3578 (?)          |
| Lucky Cat   | DS Shroom Ridge           | 0x1354 (?)          | 0x35D4 (?)          |
| Lucky Cat   | GBA Sky Garden            | 0x13B0 (?)          | 0x3630 (?)          |
| Lucky Cat   | Tour Ninja Hideaway       | 0x140C (?)          | 0x368C (?)          |
||||
| Turnip      | Tour New York Minute      | 0x1468 (?)          | 0x36E8 (?)          |
| Turnip      | SNES Mario Circuit 3      | 0x14C4 (?)          | 0x3744 (?)          |
| Turnip      | N64 Kalimari Desert       | 0x1520 (?)          | 0x37A0 (?)          |
| Turnip      | DS Waluigi Pinball        | 0x157C (?)          | 0x37FC (?)          |
||||
| Propeller   | Tour Sydney Sprint        | 0x15D8 (?)          | 0x3858 (?)          |
| Propeller   | GBA Snow Land             | 0x1634 (?)          | 0x38B4 (?)          |
| Propeller   | Wii Mushroom Gorge        | 0x1690 (?)          | 0x3910 (?)          |
| Propeller   | Sky-High Sundae           | 0x16EC (?)          | 0x396C (?)          |
||||
| Rock        | Tour London Loop          | 0x1748 (?)          | 0x39C8 (?)          |
| Rock        | GBA Boo Lake              | 0x17A4 (?)          | 0x3A24 (?)          |
| Rock        | 3DS Rock Rock Mountain    | 0x1800 (?)          | 0x3A80 (?)          |
| Rock        | Wii Maple Treeway         | 0x185C (?)          | 0x3ADC (?)          |
||||
| Moon        | Tour Berlin Byways        | 0x18B8 (?)          | 0x3B38 (?)          |
| Moon        | DS Peach Gardens          | 0x1914 (?)          | 0x3B94 (?)          |
| Moon        | Tour Merry Mountain       | 0x1970 (?)          | 0x3BF0 (?)          |
| Moon        | 3DS Rainbow Road          | 0x19CC (?)          | 0x3C4C (?)          |
||||
| Fruit       | Tour Amsterdam Drift      | 0x1A28 (?)          | 0x3CA8 (?)          |
| Fruit       | GBA Riverside Park        | 0x1A84 (?)          | 0x3D04 (?)          |
| Fruit       | Wii DK Summit             | 0x1AE0 (?)          | 0x3D60 (?)          |
| Fruit       | Yoshi’s Island            | 0x1B3C (?)          | 0x3DBC (?)          |
||||
| Boomerang   | Tour Bangkok Rush         | 0x1B98 (?)          | 0x3E18 (?)          |
| Boomerang   | DS Mario Circuit          | 0x1BF4 (?)          | 0x3E74 (?)          |
| Boomerang   | GCN Waluigi Stadium       | 0x1C50 (?)          | 0x3ED0 (?)          |
| Boomerang   | Tour Singapore Speedway   | 0x1CAC (?)          | 0x3F2C (?)          |
||||
| Feather     | Tour Athens Dash          | 0x1D08 (?)          | 0x3F88 (?)          |
| Feather     | GCN Daisy Cruiser         | 0x1D64 (?)          | 0x3FE4 (?)          |
| Feather     | Wii Moonview Highway      | 0x1DC0 (?)          | 0x4040 (?)          |
| Feather     | Squeaky Clean Sprint      | 0x1E1C (?)          | 0x409C (?)          |
||||
| Cherry      | Tour Los Angeles Laps     | 0x1E78 (?)          | 0x40F8 (?)          |
| Cherry      | GBA Sunset Wilds          | 0x1ED4 (?)          | 0x4154 (?)          |
| Cherry      | Wii Koopa Cape            | 0x1F30 (?)          | 0x41B0 (?)          |
| Cherry      | Tour Vancouver Velocity   | 0x1F8C (?)          | 0x420C (?)          |
||||
| Acorn       | *Wave 6 not yet released* | 0x1FE8 (?)          | 0x4268 (?)          |
| Acorn       | *Wave 6 not yet released* | 0x2044 (?)          | 0x42C4 (?)          |
| Acorn       | *Wave 6 not yet released* | 0x20A0 (?)          | 0x4320 (?)          |
| Acorn       | *Wave 6 not yet released* | 0x20FC (?)          | 0x437C (?)          |
||||
| Spiny       | *Wave 6 not yet released* | 0x2158 (?)          | 0x43D8 (?)          |
| Spiny       | *Wave 6 not yet released* | 0x21B4 (?)          | 0x4434 (?)          |
| Spiny       | *Wave 6 not yet released* | 0x2210 (?)          | 0x4490 (?)          |
| Spiny       | *Wave 6 not yet released* | 0x226C (?)          | 0x44EC (?)          |