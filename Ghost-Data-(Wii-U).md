Special thanks to [Adam](https://gbatemp.net/threads/post-your-wiiu-cheat-codes-here.395443/page-454#post-8640417), [Scutlet](https://github.com/Scutlet), and Will for helping to gather the below information.

**Quick Note about Mario Kart 8 Ghost Data**<br>
The game is unable to download or playback times that are exactly 0:00.000. The player can also never get a time that is slower than 9:59.999, since the game simply ends the Time Trial run instantly once it hits this time. Additionally, if a player manages to complete a Time Trial run with a time of 5:00.000 or slower, then the game will not create a ghost for this run. Therefore, the slowest possible time that one can achieve in this game while still being able to save the ghost data is a 4:59.999 (or a 4:59.983 on both Mount Wario and Big Blue, since both of these tracks have timer oddities).

# Filename Format
Mario Kart 8 ghost files take the `.dat` extension. The filenames for these ghost files also have a special format that must be followed. This is done so that whenever a user previews a ghost on the ghost selection screen, the game can quickly load the relevant data without needing to directly access a particular ghost file's contents. Below are a few sample ghost filenames. (Note that spaces are added for clarity, no filename ever contains a space.)
<pre>gs 14 24 07 00 00 00 03 06 20d377 02f3d5 02a21e 02b16c 93b3e7 93b3e7 00570069006c006c00690061006d000000000000 31 0000                .dat
gs 0c 1c 00 00 00 00 00 00 2031ba 02a0b5 028190 02835d 93b3e7 93b3e7 00570069006c006c00690061006d000000000000 31 000000              .dat
sg 23 33 1f 00 00 20 13 0c 20b09c 02d00b 02b0e2 02a397 93b3e7 93b3e7 004e0069006e26050043006c0061007500640069 6e 000000              .dat
dg 00 26 1d 00 00 1d 0f 0b 000004 00000c 000003 000000 93b3e7 93b3e7 004f006c006900760069006100200048002e0000 9a 000000 93b3e793b3e7 .dat</pre>
Below is a table detailing each portion of the filename. Note that the offset and size values are in terms of characters. They are also in _decimal_ to make counting easier in this instance.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0      | 2    | Type of Replay<br>`gs`: Player's Own Record<br>`sg`: Staff Ghost<br>`dg`: Downloaded Ghost<br>`rp`: MKTV Replay (completely different filename and file format) |
| 2      | 2    | An identifier value that takes one of two forms:<br><ol><li>For `gs` & `sg` ghosts:<br>Simply subtract 0x10 from the track ID.<br><br></li><li>For `dg` ghosts:<br>Must be between `00` and `0f` inclusive.<br>This is used to enforce the 16 downloaded ghost limit. A ghost file with a value outside this range simply gets deleted. If two or more ghost files contain the same value, then the one with the lowest track ID remains and all others with this ID get deleted.</li></ol> |
| 4      | 2    | [Track ID](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) |
| 6      | 2    | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 8      | 2    | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Only used by Yoshi, Shy Guy, and Mii. All other characters default to a value of `00`. |
| 10     | 2    | [Mii Weight Class ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Only used by Mii. All other characters default to a value of `00`. |
| 12     | 2    | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 14     | 2    | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 16     | 2    | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |
| 18     | 6    | Total Time<br>This is divided up into three sections. Each section is a big-endian hex string representation, with the first, middle, and final sections being one, two, and three characters in length respectively. The first, middle, and final sections represent the following respectively: <ol><li>Minutes</li><li>Seconds</li><li>Milliseconds</li></ol>To show how this works in practice, take an example value of `1170d8`.<br>`1` = 1 minute<br>`17` = 23 seconds<br>`0d8` = 216 milliseconds<br>Thus, `1170d8` represents a total time of 1:23.216. |
| 24     | 6    | Lap 1 Splits (same format as above) |
| 30     | 6    | Lap 2 Splits (same format as above) |
| 36     | 6    | Lap 3 Splits (same format as above) |
| 42     | 6    | Lap 4 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `93b3e7`, which represents a time of 9:59.999. |
| 48     | 6    | Lap 5 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `93b3e7`. |
| 54     | 40   | Mii Name (represented as a hex string that follows a UTF-16 Big-Endian format) |
| 94     | 2    | [Country ID](https://docs.google.com/spreadsheets/d/1mSAomO_msfNllNsPeXbgU6UbJaGV5t6NvbZi6ebPFx4) |
| 96     | 2    | Motion Controls Flag (indicated by the Wheel icon in-game)<br>`00`: No Substantial Motion Controls Usage<br>`01`: Substantial Motion Controls Usage |
| 98     | 1    | Unknown<br>Appears to always be `0` for vanilla ghosts. This character must be a digit (`0` through `9`). Lowercase letters (`a` through `z`) are also intended to be permitted; however, the game will delete the ghost if it contains anything other than a digit at this position. |
| 99     | 1/3  | Padding<br>Always either `0` or `000`. Although it isn't entirely known what causes it to be either 1 or 3 characters in length, this portion *must* be 3 characters in length in the following cases:<ul><li>If the ghost is either a staff ghost or a downloaded ghost</li><li>If there is more information in the filename that follows this portion</li></ul> |

The following portions are not included in every ghost's filename. Although it isn't entirely known what causes these to appear or not, there are a few definitive instances where they *must* appear in the filename after the previous section. All staff ghosts for the tracks released with DLC Pack 2 and all ghosts that are downloaded after the release of DLC Pack 2 must contain these splits in the filename. Additionally, any ghost that is set on (GCN) Baby Park must contain these splits in the filename. All other cases are not yet known.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 102    | 6    | Lap 6 Splits (same format as previous lap splits)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `93b3e7`. |
| 108    | 6    | Lap 7 Splits (same format as above)<br>Used only on (GCN) Baby Park. For all other tracks, it uses a placeholder value of `93b3e7`. |

---

# Ghost Data Format
Ghost data can either be extracted directly from the game and its save data or be downloaded from the leaderboards server by using the [HTTP](https://anynet.readthedocs.io/en/latest/reference/http/) module from the [anynet](https://github.com/kinnay/anynet) package alongside the [DataStoreGetParam](https://github.com/Kinnay/NintendoClients/wiki/Data-Store-Protocol#datastorepreparegetparam-structure) class from the [Nintendo Clients](https://github.com/kinnay/NintendoClients) package. **Assume everything to be *Big-Endian* unless otherwise specified.**

## Additional Header
Ghost data that either was set by the player themselves in-game or was downloaded from the leaderboards in-game has an additional 0x48-byte header at the very beginning of the data. **This header does not exist in staff ghost data nor in ghost data that is downloaded using the Nintendo Clients package.** The table below contains information about this header portion.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 0x04 | File Type<br>The hex values are always `43 54 47 30` (or `CTG0` when converting each byte to ASCII) |
| 0x04   | 0x04 | Game Version (?) |
| 0x08   | 0x04 | File Size (in bytes) |
| 0x0C   | 0x2C | Padding (?)<br>The hex values appear to always consist of zeros |
| 0x38   | 0x04 | CRC-32 Checksum (for all bytes from offset 0x48 till the end) |
| 0x3C   | 0x0C | Padding (?)<br>The hex values appear to always consist of zeros |

## Information Section
The remaining offset values will assume that the additional 0x48 bytes of header data are **not present** in the ghost file, so if you're using ghost data that was either set in-game or downloaded in-game, then add an additional 0x48 to each of the offsets below.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 6    | Unknown, but the hex values are always the same:<br>`00 00 04 00 03 A0` |
| 0x06   | 2    | File Version (?) |
| 0x08   | 4    | Size of Payload (everything after the 0x48-byte header) |

### Timestamp
When a new ghost is created, the timestamp from the user's local time is used and included in the ghost data.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x0C   | 4    | uint32 | Year          |
| 0x10   | 4    | uint32 | Month         |
| 0x14   | 4    | uint32 | Day           |
| 0x18   | 4    | uint32 | Weekday<br>From `0` (Sunday) to `6` (Saturday) |
| 0x1C   | 4    | uint32 | Hour (?)      |
| 0x20   | 4    | uint32 | Minute (?)    |
| 0x24   | 4    | uint32 | Second (?)    |

### Character and Vehicle Combination
| Offset | Size | Format | Description |
| ------ | ---- | ------ | ----------- |
| 0x2C   | 4    | uint32 | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 0x30   | 4    | uint32 | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 0x34   | 4    | uint32 | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |
| 0x38   | 4    | uint32 | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 0x3C   | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, or Mii; defaults to `00` for all other characters
| 0x3D   | 1    | uint8  | [Mii Weight Class ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Seems to be used only by runs which use Mii; defaults to `00` for all other characters

### Course Info
| Offset | Size | Format | Description |
| ------ | ---- | ------ | ----------- |
| 0x17C  | 4    | uint32 | [Track ID](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) |

### Mii Info
In every single ghost file there is embedded Mii data so that the game can reconstruct the Mii in the case that a Mii was used in the run. Below is the start offset and size of the Mii data. The complete breakdown of the Wii U Mii data structure can be found [here](https://www.3dbrew.org/wiki/Mii#Mii_format).
| Offset | Size |       Format       |    Description    |
| ------ | ---- | ------------------ | ----------------- |
| 0x244  | 0x5C | Mii Data Structure | Embedded Mii Data |
| 0x2A0  | 0x02 | Padding            | Always `00 00`    |
| 0x2A2  | 0x02 | XMODEM CRC-16      | Checksum (for all bytes in the embedded Mii Data and the two bytes of padding) |

Below are a few offsets within the embedded Mii data that may be of interest.
| Offset | Size |          Format          | Description |
| ------ | ---- | ------------------------ | ----------- |
| 0x25E  | 0x14 | UTF-16[] (Little-Endian) | Mii Name (if a Mii wasn't used in the run then the User Mii data is used instead) |
| 0x28C  | 0x14 | UTF-16[] (Little-Endian) | Mii Creator Name (if a Mii wasn't used in the run then the User Mii data is used instead) |

### Location Info
| Offset | Size | Format | Description |
| ------ | ---- | ------ | ----------- |
| 0x2A4  | 1    | uint8  | [Country ID](https://docs.google.com/spreadsheets/d/1mSAomO_msfNllNsPeXbgU6UbJaGV5t6NvbZi6ebPFx4) |
| 0x2A5  | 1    | uint8  | [Sub-region ID](https://docs.google.com/spreadsheets/d/1mSAomO_msfNllNsPeXbgU6UbJaGV5t6NvbZi6ebPFx4) (State/Region/Prefecture/etc.) |
| 0x2A8  | 1    | uint8  | Country ID (unknown why it's repeated) |
| 0x2A9  | 1    | uint8  | Sub-region ID (unknown why it's repeated) |

### Player Info
| Offset | Size |  Format  | Description |
| ------ | ---- | -------- | ----------- |
| 0x304  | 0x14 | UTF-16[] | Mii Name (if a Mii wasn't used in the run then the User Mii data is used instead) |

### Total Time and Lap Splits
#### Lap 1 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x330  | 2    | uint16 | Minutes       |
| 0x332  | 1    | uint8  | Seconds       |
| 0x334  | 2    | uint16 | Milliseconds  |

#### Lap 2 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | -------| ------------- |
| 0x33C  | 2    | uint16 | Minutes       |
| 0x33E  | 1    | uint8  | Seconds       |
| 0x340  | 2    | uint16 | Milliseconds  |

#### Lap 3 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x348  | 2    | uint16 | Minutes       |
| 0x34A  | 1    | uint8  | Seconds       |
| 0x34C  | 2    | uint16 | Milliseconds  |

#### Lap 4 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x354  | 2    | uint16 | Minutes       |
| 0x356  | 1    | uint8  | Seconds       |
| 0x358  | 2    | uint16 | Milliseconds  |

#### Lap 5 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x360  | 2    | uint16 | Minutes       |
| 0x362  | 1    | uint8  | Seconds       |
| 0x364  | 2    | uint16 | Milliseconds  |

#### Total Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x36C  | 2    | uint16 | Minutes       |
| 0x36E  | 1    | uint8  | Seconds       |
| 0x370  | 2    | uint16 | Milliseconds  |

#### Lap 6 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x384  | 2    | uint16 | Minutes       |
| 0x386  | 1    | uint8  | Seconds       |
| 0x388  | 2    | uint16 | Milliseconds  |

#### Lap 7 Time
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x390  | 2    | uint16 | Minutes       |
| 0x392  | 1    | uint8  | Seconds       |
| 0x394  | 2    | uint16 | Milliseconds  |