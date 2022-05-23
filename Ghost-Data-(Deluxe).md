Special thanks to [Adam](https://gbatemp.net/threads/post-your-wiiu-cheat-codes-here.395443/page-454#post-8640417) and Will for helping to gather the [Wii U equivalent](https://github.com/Dinostraw/MK8Leaderboards/wiki/Ghost-Data-(Wii-U)) of the below information.

**Quick Note about Mario Kart 8 Deluxe Ghost Data**<br>
The game is unable to download or playback times that are exactly 0:00.000. The player can also never get a time that is slower than 9:59.999, since the game simply ends the Time Trial run instantly once it hits this time. Additionally, if a player manages to complete a Time Trial run with a time of 5:00.000 or slower, then the game will not create a ghost for this run. Therefore, the slowest possible time that one can achieve in this game while still being able to save the ghost data is a 4:59.999. (The slowest possible times are actually a 4:59.983 on both Mount Wario and Big Blue and a 4:59.984 on Tour Paris Promenade, and this is because each of these tracks have timer oddities.)

# Filename Format
Mario Kart 8 Deluxe ghost files take the `.dat` extension. The filenames for these ghost files also have a special format that must be followed. This is done so that whenever a user previews a ghost on the ghost selection screen, the game can quickly load the relevant data without needing to directly access a particular ghost file's contents. So for any data value that spans more than a single byte (take each character in the Player name for instance), then the byte order will be the reverse of what appears in the actual ghost data. Below are a few sample ghost filenames. (Note that spaces are added for clarity, no filename ever contains a space.)
<pre>sg 1e 2e 0a 00 00 06 07 02 2090ab 02b31b 02a2b9 02a2a7 000000 000000 000000 000000 004e0069006e2605004d0069007a00750068006f 4a50 000000.dat
sg 37 52 10 06 00 17 00 00 21432d 02f3aa 02e17a 02e1f1 000000 000000 000000 000000 004e0069006e2605004600610075007300740069 4652 000000.dat
fg 2d 3d 15 00 00 19 0f 03 03b2fd 00a1ca 008253 00730c 0080aa 008016 0081aa 00813a 004e0069006e2605004c0065006f006e0065006c 5553 000000.dat
fg 2f 3f 01 00 00 1b 03 09 10d204 01a10a 015190 019352 000000 000000 000000 000000 004e0069006e2605005200690065000000060000 4a50 000000.dat
</pre>
Below is a table detailing each portion of the filename. For some reason, data that was originally more than one byte long gets represented as big-endian hex strings despite the fact that the ghost data itself is formatted as little-endian. The offset is in terms of characters. The offset and size values are also in _decimal_ to make counting easier in this instance.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0      | 2    | Type of Replay<br>`gs`: Player's Own Record<br>`sg`: 150cc Staff Ghost<br>`fg`: 200cc Staff Ghost<br>`dg`: Downloaded Ghost<br>`rp`: MKTV Replay (completely different filename and file format) |
| 2      | 2    | An identifier value that takes one of two forms:<br><ol><li>For `gs`, `sg`, & `fg` ghosts:<br>If the track is one of the 48 base-game tracks, then simply subtract 0x10 from the track ID.<br>If the track is one of the new DLC tracks, subtract 0x1B from the track ID instead.<br><br></li><li>For `dg` ghosts:<br>Normally one of four possible values: `00`, `01`, `02`, `03`<br>This is likely because the game only lets you download 4 ghosts per track. This also allows the game to differentiate between ghosts which have otherwise identical data in the filename.</li></ol> |
| 4      | 2    | Track ID<br>Reference the [Base-Game Track IDs](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) and [DLC Track IDs](https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs) by clicking the appropriate links. |
| 6      | 2    | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 8      | 2    | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Only used by Yoshi, Shy Guy, both Inklings, Link (?), and Mii. All other characters default to a value of `00`. |
| 10     | 2    | [Mii Weight Class ID (?)](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Only used by Mii. All other characters default to a value of `00`. |
| 12     | 2    | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 14     | 2    | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 16     | 2    | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |
| 18     | 6    | Total Time<br>This is divided up into three sections. Each section is a big-endian hex string representation, with the first, middle, and final sections being one, two, and three characters in length respectively. The first, middle, and final sections represent the following respectively: <ol><li>Minutes</li><li>Seconds</li><li>Milliseconds</li></ol>To show how this works in practice, take an example value of `1170d8`.<br>`1` = 1 minute<br>`17` = 23 seconds<br>`0d8` = 216 milliseconds<br>Thus, `1170d8` represents a total time of 1:23.216. |
| 24     | 6    | Lap 1 Splits (same format as above) |
| 30     | 6    | Lap 2 Splits (same format as above) |
| 36     | 6    | Lap 3 Splits (same format as above) |
| 42     | 6    | Lap 4 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `000000`, which represents a time of 0:00.000. |
| 48     | 6    | Lap 5 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `000000`. |
| 54     | 6    | Lap 6 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `000000`. |
| 60     | 6    | Lap 7 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `000000`. |
| 66     | 40   | Player Name (represented as a hex string that follows a UTF-16 Big-Endian format) |
| 106    | 4    | Country / Region ID (?) (represented as a big-endian hex string) |
| 110    | 6    | Padding (?)<br>Seems to always be `000000`. |

---

# Ghost Data Format
Ghost data can either be extracted directly from the game and its save data or be downloaded from the leaderboards server by using the [HTTP](https://anynet.readthedocs.io/en/latest/reference/http/) module from the [anynet](https://github.com/kinnay/anynet) package alongside the [DataStoreGetParam](https://github.com/Kinnay/NintendoClients/wiki/Data-Store-Protocol#datastorepreparegetparam-structure) class from the [Nintendo Clients](https://github.com/kinnay/NintendoClients) package. Below are some of the known offsets and their descriptions. **Assume everything to be *Little-Endian* unless otherwise specified.**

## Additional Header
Ghost data that either was set by the player themselves in-game or was downloaded from the leaderboards in-game has an additional 0x48-byte header at the very beginning of the data. **This header does not exist in staff ghost data nor in ghost data that is downloaded using the Nintendo Clients package.** While most of this 0x48-byte header is unknown, below is some information that is known about it.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x04   | 4    | Unknown, but the hex values are always the same:<br>`43 54 47 30` (or `0GTC` when converting each byte to ASCII) |

## Information Section
The remaining offset values will assume that the additional 0x48 bytes of header data are **not present** in the ghost file, so if you're using ghost data that was either set in-game or downloaded in-game, then add an additional 0x48 to each of the offsets below.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 8    | Unknown, but the hex values are always the same:<br>`00 0C 00 00 00 00 20 00` |

### Timestamp
When a new ghost is created, the timestamp from the user's local time is used and included in the ghost data.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x0C   | 4    | uint32 | Year          |
| 0x10   | 4    | uint32 | Month         |
| 0x14   | 4    | uint32 | Day           |
| 0x18   | 4    | uint32 | Time Zone (?) |
| 0x1C   | 4    | uint32 | Hour (?)      |
| 0x20   | 4    | uint32 | Minute (?)    |
| 0x24   | 4    | uint32 | Second (?)    |

### Character and Vehicle Combination
It is currently unclear why each of these values occur at two separate offsets and in the exact same sequence.
|    Offsets    | Size | Format | Description |
| ------------- | ---- | ------ | ----------- |
| 0x05C & 0x210 | 4    | uint32 | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 0x060 & 0x214 | 4    | uint32 | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 0x064 & 0x218 | 4    | uint32 | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |
| 0x068 & 0x21C | 4    | uint32 | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 0x06C & 0x220 | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, both Inklings, Link (?), and Mii; defaults to `00` for all other characters
| 0x06D & 0x221 | 1    | uint8  | [Mii Weight Class (?)](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Seems to be used only by runs which use Mii; defaults to `00` for all other characters

### Course Info
| Offset  | Size | Format | Description |
| ------- | ---- | ------ | ----------- |
| 0x1CC   | 4    | uint32 | Track ID<br>Reference the [Base-Game Track IDs](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) and [DLC Track IDs](https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs) by clicking the appropriate links. |

### Player Info
| Offset  | Size |  Format  | Description |
| ------- | ---- | -------- | ----------- |
| 0x254   | 0x14 | UTF-16[] | Mii Name    |
| 0x2A0   | 0x04 | uint32   | Country / Region ID (?) |
| 0x300   | 0x14 | UTF-16[] | Player Name (Nickname on the User Profile) |

### Total Time and Lap Splits
#### Lap 1 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x334  | 1    | uint8  | Minutes       |
| 0x335  | 1    | uint8  | Seconds       |
| 0x336  | 2    | uint16 | Milliseconds  |

#### Lap 2 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x33C  | 1    | uint8  | Minutes       |
| 0x33D  | 1    | uint8  | Seconds       |
| 0x33E  | 2    | uint16 | Milliseconds  |

#### Lap 3 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x344  | 1    | uint8  | Minutes       |
| 0x345  | 1    | uint8  | Seconds       |
| 0x346  | 2    | uint16 | Milliseconds  |

#### Lap 4 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x34C  | 1    | uint8  | Minutes       |
| 0x34D  | 1    | uint8  | Seconds       |
| 0x34E  | 2    | uint16 | Milliseconds  |

#### Lap 5 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x354  | 1    | uint8  | Minutes       |
| 0x355  | 1    | uint8  | Seconds       |
| 0x356  | 2    | uint16 | Milliseconds  |

#### Lap 6 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x35C  | 1    | uint8  | Minutes       |
| 0x35D  | 1    | uint8  | Seconds       |
| 0x35E  | 2    | uint16 | Milliseconds  |

#### Lap 7 Time
Currently used by only GCN Baby Park; all other tracks simply have zero values for each offset.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x364  | 1    | uint8  | Minutes       |
| 0x365  | 1    | uint8  | Seconds       |
| 0x366  | 2    | uint16 | Milliseconds  |

#### Lap 8 Time
All ghost data seems to contain filler values across the 4 bytes which make up a lap time. This filler value is `09 3B E7 03`, which is equivalent to a time of 9:59.999. This suggests that the developers left room for a track in Time Trials to last for up to 10 laps, but the offsets for this, Lap 9, and Lap 10 currently go unused by any track in the game. It's interesting that this data isn't simply all zeros, since for tracks other than GCN Baby Park, laps 4 through 7 simply contain zero values at each offset.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x36C  | 1    | uint8  | Minutes       |
| 0x36D  | 1    | uint8  | Seconds       |
| 0x36E  | 2    | uint16 | Milliseconds  |

#### Lap 9 Time
All ghost data seems to contain filler values that read `09 3B E7 03`, refer to Lap 8 for the full explanation.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x374  | 1    | uint8  | Minutes       |
| 0x375  | 1    | uint8  | Seconds       |
| 0x376  | 2    | uint16 | Milliseconds  |

#### Lap 10 Time
All ghost data seems to contain filler values that read `09 3B E7 03`, refer to Lap 8 for the full explanation.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x37C  | 1    | uint8  | Minutes       |
| 0x37D  | 1    | uint8  | Seconds       |
| 0x37E  | 2    | uint16 | Milliseconds  |

#### Total Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x384  | 1    | uint8  | Minutes       |
| 0x385  | 1    | uint8  | Seconds       |
| 0x386  | 2    | uint16 | Milliseconds  |