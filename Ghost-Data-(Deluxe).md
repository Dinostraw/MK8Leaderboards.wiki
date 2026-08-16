Special thanks to [Adam](https://gbatemp.net/threads/post-your-wiiu-cheat-codes-here.395443/page-454#post-8640417), [Kinnay](https://github.com/kinnay), [Scutlet](https://github.com/Scutlet), and Will for helping to gather the [Wii U equivalent](https://github.com/Dinostraw/MK8Leaderboards/wiki/Ghost-Data-(Wii-U)) of the below information.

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
        <a href="https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids">Character Variant ID</a> (represented as a hex string)<br>Only used by Yoshi, Shy Guy, either Inkling, either Mii, or Birdo. All other characters default to a value of <code>00</code>.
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
        <code>00</code>: No Substantial Motion Controls Usage (80% or below)<br>
        <code>01</code>: Substantial Motion Controls Usage (above 80%)<br>
        <code>02</code>: Gold Motion Controls (above 80% plus at least 50 of the last 100 races used motion)
      </td>
    </tr>
    <tr>
      <td>112</td><td>4</td>
      <td colspan="2">Always <code>0000</code> (Hard-coded)</td>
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
| 0x00   | 0x04 | File Type<br>Always `30 47 54 43` (or `0GTC` when converting each byte to ASCII) |
| 0x04   | 0x04 | Game Version (?)<br>Unused on Deluxe; always zeros |
| 0x08   | 0x04 | File Size (in bytes) |
| 0x0C   | 0x2C | Padding (?)<br>Always zeros |
| 0x38   | 0x04 | CRC-32 Checksum (for all bytes from offset 0x48 till the end) |
| 0x3C   | 0x04 | CRC-32 Checksum (unused; always zeros) |
| 0x40   | 0x04 | CRC-32 Checksum (unused; always zeros) |
| 0x44   | 0x04 | CRC-32 Checksum (unused; always zeros) |

## Information Section
The remaining offset values will assume that the additional 0x48 bytes of header data are **not present** in the ghost file, so if you're using ghost data that was either set or downloaded in-game, then add an additional 0x48 to each of the offsets below. The table below describes this section in its entirety. It is further broken down into various other structures which are detailed afterwards in their own subsections.
| Offset | Size  | Format | Description |
| ------ | ----- | ------ | ----------- |
| 0x000  | 0x004 | uint32 | Section Size<br>Always `0xC00` |
| 0x004  | 0x004 | uint32 | System Version (Always 1.0.0)<br>Assume a bit-order of LSB to MSB:<br><ul><li>Bits 00-10: Patch level ID</li><li>Bits 11-20: Minor version ID</li><li>Bits 21-31: Major version ID</li></ul> |
| 0x008  | 0x004 | uint32 | Size of Payload (everything after the 0x48-byte header) |
| 0x00C  | 0x01C | [Timestamp](#timestamp) | Creation Timestamp (in Local Time) |
| 0x028  | 0x004 | uint32 | CRC-32 Checksum<br>This value is first zeroed out, and then a CRC-32 is calculated over the entire file (excluding the additional header); the resulting value is then set here |
| 0x02C  | 0x1E4 | [RaceInfo](#race-info) | General Race Information |
| 0x210  | 0x01C | [DriverInfo](#driver-info) | Character and Vehicle Combination<br>Under normal circumstances, this is an exact duplicate of the first entry in the DriverInfo array |
| 0x22C  | 0x004 | uint32 | Padding (?)<br>Always zeros |
| 0x230  | 0x100 | [PlayerInfo](#player-info) | Player Information |
| 0x330  | 0x050 | [RaceTime](#race-time)[10] | Laps 1-10 |
| 0x380  | 0x008 | [RaceTime](#race-time) | Total Time |
| 0x388  | 0x008 | [RaceKartResult](#race-kart-result) | Race Result Information |
| 0x390  | 0x001 | uint8   | Filename Version<br>Always zero |
| 0x391  | 0x001 | uint8   | File Version |
| 0x392  | 0x002 | uint16  | Padding (?)<br>Always zeros |
| 0x394  | 0x608 | [RecordKartData](#record-kart-data) | Unknown |
| 0x99C  | 0x004 | uint32  | Padding (?)<br>Always zeros |
| 0x9A0  | 0x260 | uint8[] | Padding (?)<br>Always zeros |

### Timestamp
When a new ghost is created, the timestamp from the user's local time is used and included in the ghost data.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x00   | 4    | uint32 | Year          |
| 0x04   | 4    | uint32 | Month         |
| 0x08   | 4    | uint32 | Day           |
| 0x0C   | 4    | uint32 | Weekday<br>From `0` (Sunday) to `6` (Saturday) |
| 0x10   | 4    | uint32 | Hour          |
| 0x14   | 4    | uint32 | Minute        |
| 0x18   | 4    | uint32 | Second        |

### Race Info
Quite a bit of information about the run is stored in the ghost data. This includes various settings, flags, driver information, the track, and others related to the run.
| Offset | Size  | Format |  Description  |
| ------ | ----- | ------ | ------------- |
| 0x000  | 0x004 | int32  | Play Type<br>`0`: Local<br>`1`: Wi-Fi<br>`2`: Build Test |
| 0x004  | 0x004 | int32  | Participation Type<br>`0`: Race<br>`1`: Replay<br>`2`: Spectate |
| 0x008  | 0x004 | int32  | Gamemode<br>`0`: Grand Prix (impossible for vanilla ghosts)<br>`1`: VS Race (impossible for vanilla ghosts)<br>`2`: Time Trials<br>`3`: Battle (impossible for vanilla ghosts)<br>`4`: Title Race (impossible for vanilla ghosts)<br>`5`: Menu (impossible for vanilla ghosts)<br>`6`: Theater Menu (impossible for vanilla ghosts)<br>`7`: Customizer (impossible for vanilla ghosts) |
| 0x00C  | 0x004 | int32  | Battle Mode<br>`0`: Coin Runners (impossible for vanilla ghosts)<br>`1`: Balloon Battle (impossible for vanilla ghosts)<br>`2`: Renegade Roundup (impossible for vanilla ghosts)<br>`3`: Bob-omb Blast (impossible for vanilla ghosts)<br>`4`: Shine Thief (impossible for vanilla ghosts)<br>`5`: None |
| 0x010  | 0x004 | int32  | Engine Class<br>`0`: 50cc (impossible for vanilla ghosts)<br>`1`: 100cc (impossible for vanilla ghosts)<br>`2`: 150cc<br>`3`: 200cc |
| 0x014  | 0x004 | int32  | CPU Difficulty<br>`0`: Easy COM<br>`1`: Normal COM<br>`2`: Hard COM |
| 0x018  | 0x004 | int32  | Item Ruleset<br>`0`: Normal Items (impossible for vanilla ghosts)<br>`1`: Mushrooms Only (impossible for vanilla ghosts)<br>`2`: Shells Only (impossible for vanilla ghosts)<br>`3`: Bananas Only (impossible for vanilla ghosts)<br>`4`: Bob-ombs Only (impossible for vanilla ghosts)<br>`5`: No Items<br>`6`: No Items or Coins (impossible for vanilla ghosts)<br>`7`: Dynamic (impossible for vanilla ghosts)<br>`8`: Stoic (impossible for vanilla ghosts) |
| 0x01C  | 0x004 | int32  | Battle Round Length<br>`0`: 1 minute<br>`1`: 2 minutes<br>`2`: 3 minutes<br>`3`: 4 minutes<br>`4`: 5 minutes |
| 0x020  | 0x004 | int32  | Unknown |
| 0x024  | 0x002 | RaceFlags | Various flags |
| 0x026  | 0x001 | bool   | Whether the match is Mirror Mode |
| 0x027  | 0x001 | bool   | Whether teams are enabled |
| 0x028  | 0x001 | bool   | Whether teams are enabled (?) (unknown why it's repeated) |
| 0x029  | 0x001 | bool   | Whether blue team is the police team in Renegade Roundup |
| 0x02A  | 0x001 | bool   | Whether the match is neither Time Trials nor Bob-omb Blast |
| 0x02B  | 0x001 | uint8  | Unknown; always `3` |
| 0x02C  | 0x004 | uint32 | Random seed for the match |
| 0x030  | 0x150 | [DriverInfo](#driver-info)[12] | Information about each racer |
| 0x180  | 0x004 | int32  | Total Number of Racers |
| 0x184  | 0x004 | int32  | Number of Human Racers<br>A simple sum of the numbers of Master and Network Opponent racers |
| 0x188  | 0x004 | int32  | Number of Master Racers<br>The total number of human racers local to the console |
| 0x18C  | 0x004 | int32  | Number of CPU Racers |
| 0x190  | 0x004 | int32  | Number of Network Opponents<br>The total number of human racers from other consoles |
| 0x194  | 0x004 | int32  | Number of Ghosts |
| 0x198  | 0x004 | int32  | Number of Unoccupied Slots |
| 0x19C  | 0x004 | int32  | Number of Target Racers<br>Its purpose is currently unknown; used only for the title screen demo races and matches set to Build Test |
| 0x1A0  | 0x004 | int32  | Course ID<br>Reference the [Base-Game Track IDs](https://github.com/Kinnay/NintendoClients/wiki/Mario-Kart-8-Track-IDs) and [DLC Track IDs](https://github.com/Dinostraw/MK8Leaderboards/wiki/Booster-Track-IDs) by clicking the appropriate links |
| 0x1A4  | 0x040 | char[] | Test Course Name<br>Always null-terminated; used only when the course ID is set to `1` |

### Driver Info
In each Time Trial run, there may be at most two participants: the player themselves and an optional ghost. Some information for each participant gets stored within the ghost data itself. This consists of the character, vehicle combination, player type, and team for each participant. Additionally, as outlined in the [RaceInfo](#race-info) struct description, the player's own information is duplicated to another offset.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x00   | 4    | int32  | [Vehicle Body ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#vehicle-body-ids) |
| 0x04   | 4    | int32  | [Tires ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#tires-ids) |
| 0x08   | 4    | int32  | [Glider ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#glider-ids) |
| 0x0C   | 4    | int32  | [Character ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-ids) |
| 0x10   | 1    | uint8  | [Character Variant ID](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#character-variant-ids)<br>Used only by runs which use Yoshi, Shy Guy, either Inkling, either Mii, or Birdo; defaults to `00` for all other characters |
| 0x11   | 1    | uint8  | [Mii Weight Class](https://github.com/Dinostraw/MK8Leaderboards/wiki/Character-and-Vehicle-Part-IDs#mii-weight-classes)<br>Used only by runs which use either Mii; defaults to `00` for all other characters |
| 0x12   | 2    | uint16 | Padding |
| 0x14   | 4    | int32  | Player Type<br>`0`: Master<br>`1`: CPU<br>`2`: Network Opponent<br>`3`: Ghost<br>`4`: None (Unoccupied) |
| 0x18   | 4    | int32  | Team<br>`0`: Red<br>`1`: Blue<br>`2`: None (Solo) |

### Player Info
Just like on the Wii U version, every single ghost file includes information about the player at the time of the ghost being created. This includes many different statistics, flags, and even the entire Mii data struct for the player.

If a Mii was used in the run, then this Mii is included in the ghost data. Otherwise, the Mii being used for the player's save data is instead included. Regardless, Mii data is always embedded in the ghost data so that if a Mii was used in the run, the game can reconstruct it for use during playback. The complete breakdown of the Mii data structure can be found either [here](https://github.com/HEYimHeroic/mii2studio/blob/master/gen3_switchgame.ksy) (thanks to HEYimHeroic) or [here](https://github.com/kinnay/NintendoClients/wiki/Mii-Data-%28Switch%29) (thanks to Kinnay).
| Offset  | Size |  Format  | Description |
| ------- | ---- | -------- | ----------- |
| 0x00    | 0xD0 | [Common Data](https://github.com/Dinostraw/MK8Leaderboards/wiki/Common-Data-%28Deluxe%29) | Core Player Info |
| 0xD0    | 0x2A | UTF-16[] | Player Name<br>Nickname on the User Profile; only the first ten code units are ever used as a result |
| 0xFA    | 0x06 | uint8[]  | Padding (?)<br>Always zeros |

### Race Time
Both the total time and each lap or section time use this same structure. Nearly every track contains either three laps or three sections. The only exception to this is GCN Baby Park, which contains 7 laps. As such, Laps 4 through 7 are only ever used by GCN Baby Park; all other tracks simply have zeros for each offset.

Laps 8, 9 and 10, however, are a different story. For each of these laps, all ghost data contains filler values across the latter 4 bytes which make up the lap time. This filler value is `09 3B E7 03`, which is equivalent to a time of 9:59.999. This is because the game initializes each lap with its maximum possible time of 9:59.999. Once the run's splits are written to the ghost data, only Laps 1-7 are updated, leaving Laps 8-10 at their default values. This also suggests that the developers left room for a track in Time Trials to last for up to 10 laps, but the functionality remains unused.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x00   | 4    | uint32 | Padding       |
| 0x04   | 1    | uint8  | Minutes       |
| 0x05   | 1    | uint8  | Seconds       |
| 0x06   | 2    | uint16 | Milliseconds  |

### Race Kart Result
Like all the other race and battle modes, Time Trials creates a set of match results for each participating player. In the ghost data, however, just the race results for the player who set the run are stored. This includes the race ranking, a bit-packed copy of the total time of the run, and a few other flags.
| Offset | Size | Format |  Description  |
| ------ | ---- | ------ | ------------- |
| 0x00   | 4    | uint32 | Racer-Specific Flags<br>Assume a bit-order of LSB to MSB:<ul><li>Bits 00-03: Match Ranking</li><li>Bits 04-07: Match Ranking (Repeated?)</li><li>Bit 08: Whether the racer is a CPU</li><li>Bits 09-10: Motion Controls Indicators</li><li>Bits 11-20: Match Score</li><li>Bits 21-31: Padding</li></ul> |
| 0x04   | 4    | uint32 | Finish Time<br>Assume a bit-order of LSB to MSB:<ul><li>Bits 00-03: Minutes</li><li>Bits 04-09: Seconds</li><li>Bits 10-19: Milliseconds</li><li>Bits 20-31: Padding</li></ul> |

### Record Kart Data
The purpose of this struct is not understood yet.
| Offset | Size  | Format  |  Description  |
| ------ | ----- | ------- | ------------- |
| 0x00   | 0x608 | uint8[] | Unknown       |
