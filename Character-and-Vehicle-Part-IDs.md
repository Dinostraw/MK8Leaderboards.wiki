Below are the IDs for each character and vehicle part in the game. **Characters and vehicle parts that are marked with (DX) are exclusive to Mario Kart 8 Deluxe.** These Deluxe-exclusive IDs will also be visually sectioned off in each respective table. Currently incomplete.
# Character IDs
|     Character      |  ID  | ID (decimal) |
| ------------------ | :--: | :----------: |
| Mario              | 0x00 | 0            |
| Luigi              | 0x01 | 1            |
| Peach              | 0x02 | 2            |
| Daisy              | 0x03 | 3            |
| Yoshi*             | 0x04 | 4            |
| Toad               | 0x05 | 5            |
| Toadette           | 0x06 | 6            |
| Koopa Troopa       | 0x07 | 7            |
| Bowser             | 0x08 | 8            |
| Donkey Kong        | 0x09 | 9            |
| Wario              | 0x0A | 10           |
| Waluigi            | 0x0B | 11           |
| Rosalina           | 0x0C | 12           |
| Metal Mario        | 0x0D | 13           |
| Pink Gold Peach    | 0x0E | 14           |
| Lakitu             | 0x0F | 15           |
| Shy Guy*           | 0x10 | 16           |
| Baby Mario         | 0x11 | 17           |
| Baby Luigi         | 0x12 | 18           |
| Baby Peach         | 0x13 | 19           |
| Baby Daisy         | 0x14 | 20           |
| Baby Rosalina      | 0x15 | 21           |
| Larry              | 0x16 | 22           |
| Lemmy              | 0x17 | 23           |
| Wendy              | 0x18 | 24           |
| Ludwig             | 0x19 | 25           |
| Iggy               | 0x1A | 26           |
| Roy                | 0x1B | 27           |
| Morton             | 0x1C | 28           |
| Mii                | 0x1D | 29           |
| Tanooki Mario      | 0x1E | 30           |
| Link               | 0x1F | 31           |
| Male Villager      | 0x20 | 32           |
| Isabelle           | 0x21 | 33           |
| Cat Peach          | 0x22 | 34           |
| Dry Bowser         | 0x23 | 35           |
| Female Villager    | 0x24 | 36           |
|||
| Gold Mario (DX)    | 0x25 | 37           |
| Dry Bones (DX)     | 0x26 | 38           |
| Bowser Jr. (DX)    | 0x27 | 39           |
| King Boo (DX)      | 0x28 | 40           |
| Inkling Girl (DX)  | 0x29 | 41           |
| Inkling Boy (DX)   | 0x2A | 42           |

## Character Variant IDs
Yoshi, Shy Guy, both Inklings, Link, and Mii also have variants which share the exact same Character ID. These variants are instead differentiated by their own IDs in an adjacent offset. Below are the following ID values for each character's set of alts.
### Yoshi and Shy Guy Color Variants
|    Yoshi Color    |  Shy Guy Color  |  ID  | ID (decimal) |
| ----------------- | --------------- | :--: | :----------: |
| Default (*Green*) | Default (*Red*) | 0x00 | 0            |
| *Red*             | *Green*         | 0x01 | 1            |
| Blue              | Blue            | 0x02 | 2            |
| Light-blue        | Light-blue      | 0x03 | 3            |
| Yellow            | Yellow          | 0x04 | 4            |
| Pink              | Pink            | 0x05 | 5            |
| Black             | Black           | 0x06 | 6            |
| White             | White           | 0x07 | 7            |
| Orange            | Orange          | 0x08 | 8            |

### Inkling Girl and Inkling Boy Color Variants (Deluxe Only)
Inkling Girl and Inkling Boy were introduced in Deluxe, so these characters and thus their color variants are exclusive to Deluxe.
|    Girl Color    |   Boy Color    |  ID  | ID (decimal) |
| ---------------- | -------------- | :--: | :----------: |
| Default (Orange) | Default (Blue) | 0x00 | 0            |
| Lime Green       | Purple         | 0x01 | 1            |
| Magenta          | Teal           | 0x02 | 2            |

### Link Outfit Variants (Deluxe Only)
Version 1.6.0 was a free update which was themed around The Legend of Zelda: Breath of the Wild (BotW). It provided new vehicle parts themed after BotW and also gave Link an extra outfit in the form of the Champion's Tunic.
|      Outfit      |  ID  | ID (decimal) |
| ---------------- | :--: | :----------: |
| Normal           | 0x00 | 0            |
| Champion's Tunic | 0x01 (?) | 

### Mii Suits
For the sake of clarity, this section will be split into two subsections: [Normal Suits](#normal-suits) and [Amiibo Suits](#amiibo-suits). The Normal Suits are the ones which are accessible to all players, whereas the Amiibo Suits are unlocked by touching the appropriate amiibo figurine to the NFC module. If the player has not unlocked any of the Amiibo Suits, then the Normal Suits are the only ones the player has access to. The voice that gets used for a Mii when replaying the ghost data is also determined by this value. This is because the voice of the Mii is determined by both the color of its outfit and also its gender. There is not a unique voice for every individual combination of color and gender, however. Instead, the game divides the each of the 12 possible colors into distinct groups of three, and each of these distinct groups gets assigned to a unique voice. Each of these 4 groups of colors also has a male and female voice counterpart, which brings the total number of voice groups to 8. Below are each of the voice groups in the game. *The numbers assigned to each color group will be used strictly for convenience in the upcoming subsections.*
|             Colors              |     Gender     | Group Number |
| ------------------------------- | -------------- | :----------: |
| Red, Orange, Pink               | Male<br>Female | 0<br>1       |
| Yellow, Light-green, Light-blue | Male<br>Female | 2<br>3       |
| Green, Blue, Purple             | Male<br>Female | 4<br>5       |
| Brown, White, Black             | Male<br>Female | 6<br>7       |

#### Normal Suits
The Normal Suits come in a total of 12 different colors, which corresponds directly to the 12 colored outfits that a Mii can have. The player cannot directly choose which color of the Normal Suit they wish to use on their Mii, as the colored suit which gets used is directly determined by the color of their Mii. As such, if the player wishes to use a different colored Normal Suit for their Mii, they need to edit the Mii itself in order to sport a different colored suit. Each colored Normal Suit also comes in both a male and female variety, which brings the total number of Normal Suits to 24. Since (as explained above) the voice of a Mii is determined by its gender and colored outfit, these values also serve the purpose of determining which voice gets used for the Mii in the ghost data.
<table>
  <thead>
    <tr>
      <th>Color</th><th>Gender</th><th>ID</th><th>ID (decimal)</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Red</td><td>Male<br>Female</td>
      <td align="center">0x00<br>0x01 (?)</td>
      <td align="center">0<br> &nbsp; </td>
    </tr>
    <tr>
      <td>Orange</td><td>Male<br>Female</td>
      <td align="center">0x02<br>0x03 (?)</td>
      <td align="center">2<br> &nbsp; </td>
    </tr>
    <tr>
      <td>Yellow</td><td>Male<br>Female</td>
      <td align="center">0x04 (?)<br>0x05</td>
      <td align="center"> &nbsp; <br>5</td>
    </tr>
    <tr>
      <td>Light-green</td><td>Male<br>Female</td>
      <td align="center">0x06 (?)<br>0x07 (?)</td>
      <td align="center"> <br> </td>
    </tr>
    <tr>
      <td>Green</td><td>Male<br>Female</td>
      <td align="center">0x08 (?)<br>0x09 (?)</td>
      <td align="center"> <br> </td>
    </tr>
    <tr>
      <td>Blue</td><td>Male<br>Female</td>
      <td align="center">0x0A<br>0x0B</td>
      <td align="center">10<br>11</td>
    </tr>
    <tr>
      <td>Light-blue</td><td>Male<br>Female</td>
      <td align="center">0x0C (?)<br>0x0D (?)</td>
      <td align="center"> <br> </td>
    </tr>
    <tr>
      <td>Pink</td><td>Male<br>Female</td>
      <td align="center">0x0E (?)<br>0x0F (?)</td>
      <td align="center"> <br> </td>
    </tr>
    <tr>
      <td>Purple</td><td>Male<br>Female</td>
      <td align="center">0x10<br>0x11</td>
      <td align="center">16<br>17</td>
    </tr>
    <tr>
      <td>Brown</td><td>Male<br>Female</td>
      <td align="center">0x12<br>0x13</td>
      <td align="center">18<br>19</td>
    </tr>
    <tr>
      <td>White</td><td>Male<br>Female</td>
      <td align="center">0x14 (?)<br>0x15</td>
      <td align="center"> &nbsp; <br>21</td>
    </tr>
    <tr>
      <td>Black</td><td>Male<br>Female</td>
      <td align="center">0x16<br>0x17</td>
      <td align="center">22<br>23</td>
    </tr>
  </tbody>
</table>

#### Amiibo Suits
All Amiibo Suits are locked to the player by default, and none of the Amiibo Suits are obtainable through normal gameplay. The only way to unlock an Amiibo Suit is by touching any of the appropriate amiibo figures to the NFC module. However, many of these Amiibo Suits also support multiple different amiibo figurines to be used to unlock them. Once an Amiibo Suit is unlocked, the player then has it permanently on their save file.

Each Amiibo suit has a range of 8 consecutive ID values. This is because the game needs to keep track of which voice to use for the Mii upon replaying the ghost data. For each Amiibo Suit, instead of having separate ID values for each combination of color and gender, it instead has a distinct value for each voice group as described at the [start of the whole Mii Suits section](#mii-suits). In order to determine which voice group gets assigned to which Amiibo Suit ID, simply add the voice group number from the voice group table detailed earlier to the desired Amiibo suit's lowest ID. Below are the ID ranges for each Amiibo Suit. Each of these ranges are also inclusive of both its ends. *Note that the below ranges still need to be verified that they hold completely true.*
|     Amiibo Suit      |  ID Range   | ID Range (decimal) |
| -------------------- | :---------: | :----------------: |
| Mario Suit           | 0x18 - 0x1F | 24 - 31            |
| Luigi Suit           | 0x20 - 0x27 | 32 - 39            |
| Yoshi Suit           | 0x28 - 0x2F | 40 - 47            |
| Peach Suit           | 0x30 - 0x37 | 48 - 55            |
| Toad Suit            | 0x38 - 0x3F | 56 - 63            |
| Donkey Kong Suit     | 0x40 - 0x47 | 64 - 71            |
| Bowser Suit          | 0x48 - 0x4F | 72 - 79            |
| Wario Suit           | 0x50 - 0x57 | 80 - 87            |
| Captain Falcon Suit  | 0x58 - 0x5F | 88 - 95            |
| Fox Suit             | 0x60 - 0x67 | 96 - 103           |
| Varia Suit           | 0x68 - 0x6F | 104 - 111          |
| Hylian Suit          | 0x70 - 0x77 | 112 - 119          |
| Kirby Suit           | 0x80 - 0x87 | 128 - 135          |
| Rosalina Suit        | 0x88 - 0x8F | 136 - 143          |
| Pikmin Suit          | 0x90 - 0x97 | 144 - 151          |
| Animal Crossing Suit | 0x98 - 0x9F | 152 - 159          |
| PAC-MAN Suit         | 0xA0 - 0xA7 | 160 - 167          |
| Mega Man Suit        | 0xA8 - 0xAF | 168 - 175          |
| Sonic Suit           | 0xB0 - 0xBF | 176 - 183          |
|||
| Inkling Suit (DX)    | ???? |

### Mii Weight Classes
Neither the Character ID nor the Character Variant ID fields determine the weight class of the Mii used in the run. Instead, at a separate offset there is an *additional* field which holds the value for the Mii's weight class. Below are the ID values for each of the three weight classes.
| Weight Class |  ID  | ID (decimal) |
| ------------ | :--: | :----------: |
| Light        | 0x00 | 0            |
| Medium       | 0x01 | 1            |
| Heavy        | 0x02 | 2            |


# Vehicle Body IDs
Below are the IDs for each vehicle body. They will be divided into four distinct categories: karts, outward bikes, inward bikes, and ATVs. There is a gap in the ID values for the vehicle bodies on Wii U, so when Deluxe released, a few of the vehicle bodies' IDs were downshifted in order to close the gap. Thus, both ID values will be listed for a part *if and only if* its Wii U ID differs from its Deluxe ID.
## Kart IDs
|       Kart        |  ID  | ID (decimal) |
| ----------------- | ---- | ------------ |
| Standard Kart     | 0x00 | 0            |
| Pipe Frame        | 0x01 | 1            |
| Mach 8            | 0x02 | 2            |
| Steel Driver      | 0x03 | 3            |
| Cat Cruiser       | 0x04 | 4            |
| Circuit Special   | 0x05 | 5            |
| Tri-Speeder       | 0x06 | 6            |
| Badwagon          | 0x07 | 7            |
| Prancer           | 0x08 | 8            |
| Biddybuggy        | 0x09 | 9            |
| Landship          | 0x0A | 10           |
| Sneeker           | 0x0B | 11           |
| Sports Coupe      | 0x0C | 12           |
| Gold Standard     | 0x0D | 13           |
| GLA               | 0x1A | 26           |
| W 25 Silver Arrow | 0x1B | 27           |
| 300 SL Roadster   | 0x1C | 28           |
| Blue Falcon       | 0x1D | 29           |
| Tanooki Kart      | 0x1E | 30           |
| B Dasher          | 0x1F | 31           |
| Streetle          | 0x23 (Wii U)<br>0x21 (Deluxe) | 35 (Wii U)<br>33 (Deluxe) |
| P-Wing            | 0x24 (Wii U)<br>0x22 (Deluxe) | 36 (Wii U)<br>34 (Deluxe) |
|||
| Koopa Clown (DX)  | N/A (Wii U)<br>0x25 (Deluxe) | N/A (Wii U)<br>37 (Deluxe) |

## Outward Bike IDs
|      Outward Bike      |  ID  | ID (decimal) |
| ---------------------- | ---- | ------------ |
| Standard Bike          | 0x0E | 14           |
| The Duke               | 0x11 | 17           |
| Flame Rider            | 0x12 | 18           |
| Varmint                | 0x13 | 19           |
| Mr. Scooty             | 0x14 | 20           |
| City Tripper           | 0x25 (Wii U)<br>0x23 (Deluxe) | 37 (Wii U)<br>35 (Deluxe) |
|||
| Master Cycle Zero (DX) | N/A (Wii U)<br>0x28 (?) (Deluxe) | N/A (Wii U)<br>???? (Deluxe) |

## Inward Bike IDs
| Inward Bike  |  ID  | ID (decimal) |
| ------------ | :--: | :----------: |
| Comet        | 0x0F | 15           |
| Sport Bike   | 0x10 | 16           |
| Jet Bike     | 0x15 | 21           |
| Yoshi Bike   | 0x16 | 22           |
| Master Cycle | 0x20 | 32           |

## ATV IDs
|       ATV        |  ID  | ID (decimal) |
| ---------------- | ---- | ------------ |
| Standard ATV     | 0x17 | 23           |
| Wild Wiggler     | 0x18 | 24           |
| Teddy Buggy      | 0x19 | 25           |
| Bone Rattler     | 0x26 (Wii U)<br>0x24 (Deluxe) | 38 (Wii U)<br>36 (Deluxe) |
|||
| Splat Buggy (DX) | N/A (Wii U)<br>0x26 (Deluxe) | N/A (Wii U)<br>38 (Deluxe) |
| Inkstriker (DX)  | N/A (Wii U)<br>0x27 (Deluxe) | N/A (Wii U)<br>39 (Deluxe) |


# Tires IDs
|     Tires      |  ID  | ID (decimal) |
| -------------- | :--: | :----------: |
| Standard       | 0x00 | 0            |
| Monster        | 0x01 | 1            |
| Roller         | 0x02 | 2            |
| Slim           | 0x03 | 3            |
| Slick          | 0x04 | 4            |
| Metal          | 0x05 | 5            |
| Button         | 0x06 | 6            |
| Off-Road       | 0x07 | 7            |
| Sponge         | 0x08 | 8            |
| Wood           | 0x09 | 9            |
| Cushion        | 0x0A | 10           |
| Blue Standard  | 0x0B | 11           |
| Hot Monster    | 0x0C | 12           |
| Azure Roller   | 0x0D | 13           |
| Crimson Slim   | 0x0E | 14           |
| Cyber Slick    | 0x0F | 15           |
| Retro Off-Road | 0x10 | 16           |
| Gold Tires     | 0x11 | 17           |
| GLA Tires      | 0x12 | 18           |
| Triforce Tires | 0x13 | 19           |
| Leaf Tires     | 0x14 | 20           |
|||
| Ancient Tires (DX) | 0x15 (?)


# Glider IDs
|    Glider     |  ID  | ID (decimal) |
| ------------- | :--: | :----------: |
| Super Glider  | 0x00 | 0            |
| Cloud Glider  | 0x01 | 1            |
| Wario Wing    | 0x02 | 2            |
| Waddle Wing   | 0x03 | 3            |
| Peach Parasol | 0x04 | 4            |
| Parachute     | 0x05 | 5            |
| Parafoil      | 0x06 | 6            |
| Flower Glider | 0x07 | 7            |
| Bowser Kite   | 0x08 | 8            |
| Plane Glider  | 0x09 | 9            |
| MKTV Parafoil | 0x0A | 10           |
| Gold Glider   | 0x0B | 11           |
| Hylian Kite   | 0x0C | 12           |
| Paper Glider  | 0x0D | 13           |
|||
| Paraglider (DX) | 0x0E (?)