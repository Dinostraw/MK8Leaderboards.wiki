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
These are unlocked by touching the appropriate amiibo figure to the NFC module. It appears that some suits can have multiple ID values. This could perhaps be the game tracking which amiibo figure was used to unlock the particular suit and the subsequently using that value thereafter.
|      Mii Suits       |  ID  | ID (decimal) |
| -------------------- | :--: | :----------: |
| Normal Suit          | 0x00 | 0            |
| Mario Suit           | 0x1B | 27           |
| Luigi Suit           | 0x24 | 36           |
| Yoshi Suit           | 0x2B<br>0x2C | 43<br>44 |
| Peach Suit           | 0x37 | 55           |
| Toad Suit            | 0x3E | 62           |
| Donkey Kong Suit     | 0x47 | 71           |
| Bowser Suit          | 0x4C | 76           |
| Wario Suit           | 0x54 | 84           |
| Captain Falcon Suit  | 0x58<br>0x5C | 88<br>92 |
| Fox Suit             | 0x60 | 96           |
| Varia Suit           | 0x6E | 110          |
| Hylian Suit          | 0x74<br>0x75<br>0x76 | 116<br>117<br>118 |
| Kirby Suit           | 0x87 | 135          |
| Rosalina Suit        | 0x8C | 140          |
| Pikmin Suit          | 0x90 | 144          |
| Animal Crossing Suit | 0x98 | 152          |
| PAC-MAN Suit         | 0xA4 | 164          |
| Mega Man Suit        | 0xA8 | 168          |
| Sonic Suit           | 0xB6 | 182          |
|||
| Inkling Suit (DX)    | ???? |

### Mii Weight Classes
There appears to be an *additional* field at a separate offset, and this field is used to indicate the weight class of the Mii.
| Weight Class |  ID  | ID (decimal) |
| ------------ | :--: | :----------: |
| Light        | 0x00 (?) |
| Medium       | 0x01 (?) |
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
| Master Cycle Zero (DX) | N/A (Wii U)<br>0x28 (?) (Deluxe) | N/A (Wii U)<br>???? (Deluxe)      |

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