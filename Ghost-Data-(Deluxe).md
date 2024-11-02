Special thanks to [Adam](https://gbatemp.net/threads/post-your-wiiu-cheat-codes-here.395443/page-454#post-8640417), [Scutlet](https://github.com/Scutlet), and Will for helping to gather the [Wii U equivalent](https://github.com/Dinostraw/MK8Leaderboards/wiki/Ghost-Data-(Wii-U)) of the below information.

**Quick Note about Mario Kart 8 Deluxe Ghost Data**<br>
The player can never get a time that is slower than 9:59.999, since the game simply ends the Time Trial run instantly once it hits this time. Additionally, if a player manages to complete a Time Trial run with a time of 5:00.000 or slower, then the game will not create a ghost for this run. Therefore, the slowest possible time that one can achieve in this game while still being able to save the ghost data is a 4:59.999.

Prior to Version 2.3.0, several tracks experienced timer oddities. For Mount Wario and Big Blue, this meant that the slowest possible time was actually a 4:59.983. For Tour Paris Promenade, Tour Sydney Sprint, Tour Berlin Byways, and DS Peach Gardens, this meant that the slowest possible time was actually a 4:59.984. These timer oddities were fixed in Version 2.3.0, making the slowest possible time on these tracks from then onward a 4:59.999, just like the rest of the tracks in the game.

# Filename Formats
Mario Kart 8 Deluxe ghost files take the `.dat` extension. Much like the [filenames for the ghost files from Mario Kart 8 on Wii U](https://github.com/Dinostraw/MK8Leaderboards/wiki/Ghost-Data-(Wii-U)#filename-format), the filenames for these ghost files also have a special format that must be followed. However, instead of there being just a single filename format (as was the case with Wii U), there appears to be multiple different filename formats for the ghost files in Deluxe. Whichever format gets used depends on one of three things:
1. If the ghost is a player's own record
2. If it's downloaded from the leaderboards
3. If it's a staff ghost

The prefixes used in the filenames appear to be the same across all cases, however:
- `sg`: 150cc Ghost
- `fg`: 200cc Ghost
- `dg`: Downloaded Ghost
- `rp`: MKTV Replay (completely different filename and file format)

## Player's Own Ghosts
The filename format for these ghosts are actually very simple. Instead of using the filenames to load in the information needed to preview ghosts on the ghost selection screen, the game instead pulls this information from the appropriate portion of data in the `ghostlist.dat` file. Below are a few sample ghost filenames.
<pre>sg35.dat
fg09.dat
fg19.dat
fg22.dat
fg33.dat
fg36.dat</pre>
Below is a short table detailing each portion of the filename. Note that the offset and size values are in terms of characters.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0      | 2    | Type of Ghost<br>`sg`: 150cc Ghost<br>`fg`: 200cc Ghost |
| 2      | 2    | Slot ID (represented as a *decimal* string)<br>This takes one of two forms:<br><ol><li>If the track is one of the 48 base-game tracks, then simply subtract 16 from the track ID (in decimal).</li><li>If the track is one of the new DLC tracks, subtract 27 from the track ID (in decimal) instead.</li></ol>Reference the [Base-Game Track IDs](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) and [DLC Track IDs](https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs) by clicking the appropriate links. |

## Downloaded Ghosts
The filename format for these ghosts are also very simple. Just like with the Player's Own Ghosts, the does not use the filenames to load in the information needed to preview ghosts on the ghost selection screen but instead pulls this information from the appropriate portion of data in the `ghostlist.dat` file. Below are a few sample ghost filenames.
<pre>dg00.dat
dg01.dat
dg03.dat
dg04.dat
dg05.dat
dg07.dat</pre>
Below is a short table detailing each portion of the filename. Note that the offset and size values are in terms of characters.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0      | 2    | Type of Ghost<br>This is always `dg`. |
| 2      | 2    | Slot ID (represented as a *decimal* string)<br>Ranges anywhere from `00` to `31` inclusive. |

## Staff Ghosts
The staff ghosts have filenames which much more closely resemble the [filename format used for all ghosts on Wii U](https://github.com/Dinostraw/MK8Leaderboards/wiki/Ghost-Data-(Wii-U)#filename-format), though it is still formatted somewhat differently. It's unclear why Nintendo chose to go this route versus doing something similar to the above filename formats; nonetheless, the files are probably formatted in this manner so that whenever a user previews a ghost on the ghost selection screen, the game can quickly load the relevant data without needing to directly access a particular ghost file's contents. Below are a few sample staff ghost filenames. (Note that spaces are added for clarity, no filename ever contains a space.)
<pre>sg 1e 2e 0a 00 00 06 07 02 2090ab 02b31b 02a2b9 02a2a7 000000 000000 000000 000000 004e0069006e2605004d0069007a00750068006f 4a50 00 0000.dat
sg 37 52 10 06 00 17 00 00 21432d 02f3aa 02e17a 02e1f1 000000 000000 000000 000000 004e0069006e2605004600610075007300740069 4652 00 0000.dat
fg 2d 3d 15 00 00 19 0f 03 03b2fd 00a1ca 008253 00730c 0080aa 008016 0081aa 00813a 004e0069006e2605004c0065006f006e0065006c 5553 00 0000.dat
fg 2f 3f 01 00 00 1b 03 09 10d204 01a10a 015190 019352 000000 000000 000000 000000 004e0069006e2605005200690065000000060000 4a50 00 0000.dat
</pre>
Below is a table detailing each portion of the filename. For some reason, data that was originally more than one-byte long in the actual ghost data instead gets represented as big-endian hex strings, despite the fact that the ghost data itself is formatted as little-endian. So for any data value that spans more than a single byte (take each character in the Player Name for instance), the byte order will be the reverse of what appears in the actual ghost data. Note that the offset and size values are in terms of characters. They are also in _decimal_ to make counting easier in this instance.
<table>
  <thead>
    <tr>
      <th>Offset</th><th>Size</th><th colspan="2">Description</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>0</td><td>2</td>
      <td colspan="2">Type of Ghost<br>
        <code>sg</code>: 150cc Ghost<br>
        <code>fg</code>: 200cc Ghost
      </td>
    </tr>
    <tr>
      <td>2</td><td>2</td>
      <td colspan="2">Slot ID (represented as a hex string)<br>This takes one of two forms:<br>
        <ol>
          <li>If the track is one of the 48 base-game tracks, then simply subtract 0x10 from the track ID.</li>
          <li>If the track is one of the new DLC tracks, subtract 0x1B from the track ID instead.</li>
        </ol>
      </td>
    </tr>
    <tr>
      <td>4</td><td>2</td>
      <td colspan="2">Track ID (represented as a hex string)<br>Reference the <a href="https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs">Base-Game Track IDs</a> and <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs">DLC Track IDs</a> by clicking the appropriate links.</td>
    </tr>
    <tr>
      <td>6</td><td>2</td>
      <td colspan="2">
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids">Character ID</a> (represented as a hex string)
      </td>
    </tr>
    <tr>
      <td>8</td><td>2</td>
      <td colspan="2">
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids">Character Variant ID</a> (represented as a hex string)<br>Only used by Yoshi, Shy Guy, both Inklings, and Mii. All other characters default to a value of <code>00</code>.
      </td>
    </tr>
    <tr>
      <td>10</td><td>2</td>
      <td colspan="2">
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes">Mii Weight Class ID</a> (represented as a hex string)<br>Only used by Mii. All other characters default to a value of <code>00</code>.
      </td>
    </tr>
    <tr>
      <td>12</td><td>2</td>
      <td colspan="2">
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids">Vehicle Body ID</a> (represented as a hex string)
      </td>
    </tr>
    <tr>
      <td>14</td><td>2</td>
      <td colspan="2">
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids">Tires ID</a> (represented as a hex string)
      </td>
    </tr>
    <tr>
      <td>16</td><td>2</td>
      <td colspan="2">
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids">Glider ID</a> (represented as a hex string)
      </td>
    </tr>
    <tr>
      <td>18</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Total Time<br>Each field is represented as a Big-Endian hex string.</td>
    </tr>
    <tr>
      <td>19</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>21</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>24</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 1<br>Each field is represented as a Big-Endian hex string.</td>
    </tr>
    <tr>
      <td>25</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>27</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>30</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 2<br>Each field is represented as a Big-Endian hex string.</td>
    </tr>
    <tr>
      <td>31</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>33</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>36</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 3<br>Each field is represented as a Big-Endian hex string.</td>
    </tr>
    <tr>
      <td>37</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>39</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>42</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 4<br>Each field is represented as a Big-Endian hex string. Used only on (GCN) Baby Park.
        For all other tracks, it uses a placeholder value of <code>000000</code>, which represents a time of 0:00.000.
      </td>
    </tr>
    <tr>
      <td>43</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>45</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>48</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 5<br>Each field is represented as a Big-Endian hex string. Used only on (GCN) Baby Park.
        For all other tracks, it uses a placeholder value of <code>000000</code>.
      </td>
    </tr>
    <tr>
      <td>49</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>51</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>54</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 6<br>Each field is represented as a Big-Endian hex string. Used only on (GCN) Baby Park.
        For all other tracks, it uses a placeholder value of <code>000000</code>.
      </td>
    </tr>
    <tr>
      <td>55</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>57</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>60</td><td>1</td><td>Minutes</td>
      <td rowspan="3">Lap 7<br>Each field is represented as a Big-Endian hex string. Used only on (GCN) Baby Park.
        For all other tracks, it uses a placeholder value of <code>000000</code>.
      </td>
    </tr>
    <tr>
      <td>61</td><td>2</td><td>Seconds</td>
    </tr>
    <tr>
      <td>63</td><td>3</td><td>Milliseconds</td>
    </tr>
    <tr>
      <td>66</td><td>40</td>
      <td colspan="2">Player Name (represented as a hex string that follows a UTF-16 Big-Endian format)</td>
    </tr>
    <tr>
      <td>106</td><td>4</td>
      <td colspan="2">Country ID (the <a href="https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2#Officially_assigned_code_elements" rel="nofollow">two-letter country code</a> represented as a hex string that follows an ASCII format)</td>
    </tr>
    <tr>
      <td>110</td><td>2</td>
      <td colspan="2">Motion Controls Flag (indicated by the Wheel icon in-game)<br>
        <code>00</code>: No Substantial Motion Controls Usage<br>
        <code>01</code>: Substantial Motion Controls Usage
      </td>
    </tr>
    <tr>
      <td>112</td><td>4</td>
      <td colspan="2">Padding (?)<br>Seems to always be <code>0000</code>.</td>
    </tr>
  </tbody>
</table>

---

# Ghost Data Format
Ghost data can either be extracted directly from the game and its save data or be downloaded from the leaderboards server by using the [HTTP](https://anynet.readthedocs.io/en/latest/reference/http/) module from the [anynet](https://github.com/kinnay/anynet) package alongside the [DataStoreGetParam](https://github.com/Kinnay/NintendoClients/wiki/Data-Store-Protocol#datastorepreparegetparam-structure) class from the [Nintendo Clients](https://github.com/kinnay/NintendoClients) package. Below are some of the known offsets and their descriptions. **Assume everything to be *Little-Endian* unless otherwise specified.**

## Additional Header
Ghost data that either was set by the player themselves in-game or was downloaded from the leaderboards in-game has an additional 0x48-byte header at the very beginning of the data. **This header does not exist in staff ghost data nor in ghost data that is downloaded using the Nintendo Clients package.** While most of this 0x48-byte header is unknown, below is some information that is known about it.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 0x04 | File Type<br>The hex values are always `43 54 47 30` (or `0GTC` when converting each byte to ASCII) |
| 0x04   | 0x04 | Game Version (?)<br>Unused on Deluxe; the hex values always consist of zeros |
| 0x08   | 0x04 | File Size (in bytes) |
| 0x0C   | 0x2C | Padding (?)<br>The hex values appear to always consist of zeros |
| 0x38   | 0x04 | CRC-32 Checksum (for all bytes from offset 0x48 till the end) |
| 0x3C   | 0x0C | Padding (?)<br>The hex values appear to always consist of zeros |

## Information Section
The remaining offset values will assume that the additional 0x48 bytes of header data are **not present** in the ghost file, so if you're using ghost data that was either set in-game or downloaded in-game, then add an additional 0x48 to each of the offsets below.
| Offset | Size | Description |
| ------ | ---- | ----------- |
| 0x00   | 8    | Unknown, but the hex values appear to always the same:<br>`00 0C 00 00 00 00 20 00` |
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

### Engine Class
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x3C   | 4    | uint32 | Engine Class<br>`0`: 50cc (impossible for vanilla ghosts)<br>`1`: 100cc (impossible for vanilla ghosts)<br>`2`: 150cc<br>`3`: 200cc |

### Character and Vehicle Combination
It is currently unclear why each of these values occur at two separate offsets and in the exact same sequence.
|    Offsets    | Size | Format | Description |
| ------------- | ---- | ------ | ----------- |
| 0x05C & 0x210 | 4    | uint32 | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 0x060 & 0x214 | 4    | uint32 | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 0x064 & 0x218 | 4    | uint32 | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |
| 0x068 & 0x21C | 4    | uint32 | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 0x06C & 0x220 | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, both Inklings, and Mii; defaults to `00` for all other characters
| 0x06D & 0x221 | 1    | uint8  | [Mii Weight Class](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Seems to be used only by runs which use Mii; defaults to `00` for all other characters

### Course Info
| Offset  | Size | Format | Description |
| ------- | ---- | ------ | ----------- |
| 0x1CC   | 4    | uint32 | Track ID<br>Reference the [Base-Game Track IDs](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) and [DLC Track IDs](https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs) by clicking the appropriate links. |

### Mii Info
Just like on the Wii U version, in every single ghost file there is embedded Mii data so that the game can reconstruct the Mii in the case that a Mii was used in the run. Below is the start offset and size of the Mii data. The complete breakdown of the Mii data structure can be found [here](https://github.com/HEYimHeroic/mii2studio/blob/master/gen3_switchgame.ksy).
| Offset | Size |       Format       |    Description    |
| ------ | ---- | ------------------ | ----------------- |
| 0x244  | 0x58 | Mii Data Structure | Embedded Mii Data |

Below is one particular offset within the embedded Mii data that may be of interest.
| Offset | Size |  Format  |   Description    |
| ------ | ---- | -------- | ---------------- |
| 0x254  | 0x14 | UTF-16[] | Mii Name         |

### Player Info
| Offset  | Size |  Format  | Description |
| ------- | ---- | -------- | ----------- |
| 0x2A0   | 0x02 | char[]   | Country ID<br>Stored in the *reverse* order of the [two-letter country code](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2#Officially_assigned_code_elements) |
| 0x2A2   | 0x02 | uint16   | Region ID (?)<br>Unused on Deluxe; always `00 FF` |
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