from string import Template
from shutil import copyfile
import re, os, argparse
from pathlib import Path

Normal = '<sprite id="$name" offsetY="$offsetY" ic="FF4E5053" width="$w" height="$h" img="$img" left="$left" right="$right" top="$top" bottom="$bottom" />\n'
Full = '<sprite id="$name" offsetX="$offsetX" offsetY="$offsetY" f="64F6" f1="$f1" f2="$f2" ic="FF313D49" width="$w" height="$h" img="$img" left="$left" right="$right" top="$top" bottom="$bottom" />\n'

# Moving Brush:
# DOWN :  bigger negative
# UP : smaller negative
brush_only_layers = [
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_04_helmet",
        "min": 4,
        "max": 15,
        "w": 60,
        "h": 80,
        "left": -36,
        "right": 24,
        "top": -28,
        "bottom": 52,
        "offsetY": 35,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_04_helmet",
        "suffix": "damaged",
        "min": 4,
        "max": 15,
        "w": 60,
        "h": 80,
        "left": -36,
        "right": 24,
        "top": -28,
        "bottom": 52,
        "offsetY": 35,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_04_helmet",
        "suffix": "dead",
        "img": "bust_goblin_04_helmet_00_dead",
        "min": 4,
        "max": 15,
        "w": 125,
        "h": 114,
        "left": -10,
        "right": 46,
        "top": -46,
        "bottom": 4,
        "offsetY": 15,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_01_helmet",
        "min": 4,
        "max": 20,
        "w": 60,
        "h": 80,
        "left": -36,
        "right": 24,
        "top": -28,
        "bottom": 52,
        "offsetY": 35,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_01_helmet",
        "suffix": "damaged",
        "min": 4,
        "max": 20,
        "w": 60,
        "h": 80,
        "left": -36,
        "right": 24,
        "top": -28,
        "bottom": 52,
        "offsetY": 35,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_01_helmet",
        "suffix": "dead",
        "img": "bust_goblin_04_helmet_00_dead",
        "min": 4,
        "max": 20,
        "w": 125,
        "h": 114,
        "left": -10,
        "right": 46,
        "top": -46,
        "bottom": 4,
        "offsetY": 15,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_02_helmet",
        "min": 20,
        "max": 26,
        "w": 60,
        "h": 80,
        "left": -36,
        "right": 24,
        "top": -28,
        "bottom": 52,
        "offsetY": 35,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_02_helmet",
        "suffix": "damaged",
        "min": 20,
        "max": 26,
        "w": 60,
        "h": 80,
        "left": -36,
        "right": 24,
        "top": -28,
        "bottom": 52,
        "offsetY": 35,
    },
    {
        "template": [Normal],
        "entity": "goblins",
        "name": "bust_goblin_02_helmet",
        "suffix": "dead",
        "img": "bust_goblin_04_helmet_00_dead",
        "min": 20,
        "max": 26,
        "w": 125,
        "h": 114,
        "left": -10,
        "right": 46,
        "top": -46,
        "bottom": 4,
        "offsetY": 15,
    },
]


enemies = r"""

<sprite id="bust_goblin_04_head_01" offsetY="35" ic="FF4D5F5E" width="104" height="142" img="entity\goblins\bust_goblin_04_head_01.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_04_head_02" offsetY="35" ic="FF4D5F5E" width="104" height="142" img="entity\goblins\bust_goblin_04_head_02.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_04_head_03" offsetY="35" ic="FF4D5F5E" width="104" height="142" img="entity\goblins\bust_goblin_04_head_03.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_02_body_01" offsetY="35" ic="FF3C5049" width="104" height="142" img="entity\goblins\bust_goblin_02_body_01.png" left="-33" right="35" top="-46" bottom="20" />
<sprite id="bust_goblin_02_body_02" offsetY="35" ic="FF3C5049" width="104" height="142" img="entity\goblins\bust_goblin_02_body_02.png" left="-33" right="35" top="-46" bottom="20" />
<sprite id="bust_goblin_02_body_03" offsetY="35" ic="FF3C5049" width="104" height="142" img="entity\goblins\bust_goblin_02_body_03.png" left="-33" right="35" top="-46" bottom="20" />
<sprite id="bust_goblin_02_body_01_body_injured" offsetY="35" ic="FF3C5049" width="104" height="142" img="entity\goblins\bust_goblin_02_body_01_body_injured.png" left="-33" right="35" top="-46" bottom="20" />
<sprite id="bust_goblin_02_body_02_body_injured" offsetY="35" ic="FF3C5049" width="104" height="142" img="entity\goblins\bust_goblin_02_body_02_body_injured.png" left="-33" right="35" top="-46" bottom="20" />
<sprite id="bust_goblin_02_body_03_body_injured" offsetY="35" ic="FF3C5049" width="104" height="142" img="entity\goblins\bust_goblin_02_body_03_body_injured.png" left="-33" right="35" top="-46" bottom="20" />
<sprite id="bust_goblin_04_head_01_head_injured" offsetY="35" ic="FF4D5F5E" width="104" height="142" img="entity\goblins\bust_goblin_04_head_01_head_injured.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_04_head_02_head_injured" offsetY="35" ic="FF4D5F5E" width="104" height="142" img="entity\goblins\bust_goblin_04_head_02_head_injured.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_04_head_03_head_injured" offsetY="35" ic="FF4D5F5E" width="104" height="142" img="entity\goblins\bust_goblin_04_head_03_head_injured.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_01" offsetY="35" ic="FF1E242B" width="104" height="142" img="entity\goblins\bust_goblin_05_helmet_01.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_01_damaged" offsetY="35" ic="FF1E242B" width="104" height="142" img="entity\goblins\bust_goblin_05_helmet_01_damaged.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_01_dead" offsetY="15" f1="20" f2="-15" ic="FF21272E" width="125" height="114" img="entity\goblins\bust_goblin_05_helmet_01_dead.png" left="-22" right="42" top="-46" bottom="13" />
<sprite id="bust_goblin_05_helmet_02" offsetY="35" ic="FF1E242B" width="104" height="142" img="entity\goblins\bust_goblin_05_helmet_02.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_02_damaged" offsetY="35" ic="FF1E242B" width="104" height="142" img="entity\goblins\bust_goblin_05_helmet_02_damaged.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_02_dead" offsetY="15" f1="20" f2="-15" ic="FF21272E" width="125" height="114" img="entity\goblins\bust_goblin_05_helmet_02_dead.png" left="-25" right="45" top="-44" bottom="9" />
<sprite id="bust_goblin_05_helmet_03" offsetY="35" ic="FF1E242B" width="104" height="142" img="entity\goblins\bust_goblin_05_helmet_03.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_03_damaged" offsetY="35" ic="FF1E242B" width="104" height="142" img="entity\goblins\bust_goblin_05_helmet_03_damaged.png" left="-42" right="40" top="-25" bottom="39" />
<sprite id="bust_goblin_05_helmet_03_dead" offsetY="15" f1="20" f2="-15" ic="FF21272E" width="125" height="114" img="entity\goblins\bust_goblin_05_helmet_03_dead.png" left="-25" right="45" top="-48" bottom="14" />
<sprite id="bust_goblin_plates_01_01" offsetY="35" ic="FF171B1F" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_01.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_01_damaged" offsetY="35" ic="FF171C21" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_01_damaged.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_01_dead" offsetY="15" f="6402" ic="FF1C2128" width="125" height="114" img="entity\goblins\bust_goblin_plates_01_01_dead.png" top="-26" bottom="44" />
<sprite id="bust_goblin_plates_01_02" offsetY="35" ic="FF171B1F" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_02.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_02_damaged" offsetY="35" ic="FF171C21" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_02_damaged.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_02_dead" offsetY="15" f="6402" ic="FF1C2128" width="125" height="114" img="entity\goblins\bust_goblin_plates_01_02_dead.png" top="-26" bottom="44" />
<sprite id="bust_goblin_plates_01_03" offsetY="35" ic="FF171B1F" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_03.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_03_damaged" offsetY="35" ic="FF171C21" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_03_damaged.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_03_dead" offsetY="15" f="6402" ic="FF1C2128" width="125" height="114" img="entity\goblins\bust_goblin_plates_01_03_dead.png" top="-26" bottom="44" />
<sprite id="bust_goblin_plates_01_04" offsetY="35" ic="FF171B1F" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_04.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_04_damaged" offsetY="35" ic="FF171C21" width="104" height="142" img="entity\goblins\bust_goblin_plates_01_04_damaged.png" left="-38" right="41" top="-48" bottom="21" />
<sprite id="bust_goblin_plates_01_04_dead" offsetY="15" f="6402" ic="FF1C2128" width="125" height="114" img="entity\goblins\bust_goblin_plates_01_04_dead.png" top="-26" bottom="44" />
<sprite id="bust_goblin_drink_armor_01" offsetY="35" ic="FF1D1E21" width="104" height="142" img="entity\goblins\bust_goblin_drink_armor_01.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_armor_01_damaged" offsetY="35" ic="FF1D1E21" width="104" height="142" img="entity\goblins\bust_goblin_drink_armor_01_damaged.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_armor_01_dead" offsetY="15" f="6402" ic="FF212325" width="125" height="114" img="entity\goblins\bust_goblin_drink_armor_01_dead.png" left="-48" right="54" top="-48" bottom="51" />
<sprite id="bust_goblin_drink_armor_02" offsetY="35" ic="FF1D1E21" width="104" height="142" img="entity\goblins\bust_goblin_drink_armor_02.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_armor_02_damaged" offsetY="35" ic="FF1D1E21" width="104" height="142" img="entity\goblins\bust_goblin_drink_armor_02_damaged.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_armor_02_dead" offsetY="15" f="6402" ic="FF212325" width="125" height="114" img="entity\goblins\bust_goblin_drink_armor_02_dead.png" left="-48" right="54" top="-48" bottom="51" />
<sprite id="bust_goblin_drink_helmet_01" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_01.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_01_damaged" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_01_damaged.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_01_dead" offsetY="15" f1="20" f2="-15" ic="FF292A2C" width="125" height="114" img="entity\goblins\bust_goblin_drink_helmet_01_dead.png" left="-19" right="61" top="-60" bottom="19" />
<sprite id="bust_goblin_drink_helmet_02" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_02.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_02_damaged" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_02_damaged.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_02_dead" offsetY="15" f1="20" f2="-15" ic="FF292A2C" width="125" height="114" img="entity\goblins\bust_goblin_drink_helmet_02_dead.png" left="-19" right="61" top="-60" bottom="19" />
<sprite id="bust_goblin_drink_helmet_03" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_03.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_03_damaged" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_03_damaged.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_03_dead" offsetY="15" f1="20" f2="-15" ic="FF292A2C" width="125" height="114" img="entity\goblins\bust_goblin_drink_helmet_03_dead.png" left="-19" right="61" top="-60" bottom="19" />
<sprite id="bust_goblin_drink_helmet_04" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_04.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_04_damaged" offsetY="35" ic="FF232426" width="104" height="142" img="entity\goblins\bust_goblin_drink_helmet_04_damaged.png" left="-44" right="46" top="-50" bottom="57" />
<sprite id="bust_goblin_drink_helmet_04_dead" offsetY="15" f1="20" f2="-15" ic="FF292A2C" width="125" height="114" img="entity\goblins\bust_goblin_drink_helmet_04_dead.png" left="-19" right="61" top="-60" bottom="19" />

<sprite id="legend_orc_behemoth_body_01" offsetX="-5" offsetY="35" ic="FF555758" width="174" height="214" img="entity\orcs\legend_orc_behemoth_body_01.png" left="-68" right="82" top="-81" bottom="90" />
<sprite id="legend_orc_behemoth_body_01_bloodied" offsetX="-5" offsetY="35" ic="FF171844" width="174" height="214" img="entity\orcs\legend_orc_behemoth_body_01_bloodied.png" left="-68" right="82" top="-81" bottom="90" />
<sprite id="legend_orc_behemoth_body_01_dead" offsetY="30" f="64FF" ic="FF3F4149" width="169" height="139" img="entity\orcs\legend_orc_behemoth_body_01_dead.png" left="-84" right="85" top="-70" bottom="62" />
<sprite id="legend_orc_behemoth_body_01_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\orcs\legend_orc_behemoth_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="legend_orc_behemoth_body_01_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\orcs\legend_orc_behemoth_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />

<sprite id="legend_orc_behemoth_head_01" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF636C75" width="174" height="214" img="entity\orcs\legend_orc_behemoth_head_01.png" left="-68" right="36" top="-13" bottom="71" />
<sprite id="legend_orc_behemoth_head_01_bloodied" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF636C75" width="174" height="214" img="entity\orcs\legend_orc_behemoth_head_01_bloodied.png" left="-68" right="36" top="-13" bottom="71" />
<sprite id="legend_orc_behemoth_head_01_dead" offsetY="30" f="64F6" f1="40" f2="-20" ic="FF5B636F" width="169" height="139" img="entity\orcs\legend_orc_behemoth_head_01_dead.png" left="-17" right="85" top="-70" bottom="14" />
<sprite id="legend_orc_behemoth_head_dead_bloodpool" offsetY="30" f="6420" f1="40" f2="-20" width="169" height="139" img="entity\orcs\legend_orc_behemoth_head_01_dead_bloodpool.png" left="-20" right="82" top="-62" bottom="16" />

<sprite id="legend_orc_behemoth_guts" offsetY="30" f="6402" ic="FF191B63" width="169" height="139" img="entity\orcs\legend_orc_behemoth_guts.png" left="-48" right="40" top="-9" bottom="47" />

<sprite id="legend_orc_behemoth_armor_01" offsetX="-5" offsetY="35" ic="FF555758" width="174" height="214" img="entity\orcs\legend_orc_behemoth_armour_01.png" left="-68" right="72" top="-81" bottom="90" />
<sprite id="legend_orc_behemoth_armor_01_damaged" offsetX="-5" offsetY="35" ic="FF171844" width="174" height="214" img="entity\orcs\legend_orc_behemoth_armour_01_damaged.png" left="-68" right="72" top="-81" bottom="90" />
<sprite id="legend_orc_behemoth_armor_01_dead" offsetY="30" f="64FE" ic="FF3F4149" width="169" height="139" img="entity\orcs\legend_orc_behemoth_armour_01_dead.png" left="-84" right="85" top="-70" bottom="62" />
<sprite id="legend_orc_behemoth_armor_01_dead_arrows" offsetX="-5" offsetY="20" f="64FB" ic="FF41484D" width="238" height="186" img="entity\orcs\legend_orc_behemoth_armour_01_dead_arrows.png" left="-37" right="35" top="4" bottom="60" />
<sprite id="legend_orc_behemoth_armor_01_dead_guts" offsetX="-5" offsetY="20" f="6401" ic="FF101042" width="238" height="186" img="entity\orcs\legend_orc_behemoth_armour_01_dead_guts.png" left="-52" right="24" top="10" bottom="60" />
<sprite id="legend_orc_behemoth_armor_01_dead_javelin" offsetX="-5" offsetY="20" f="64FB" ic="FF131A27" width="238" height="186" img="entity\orcs\legend_orc_behemoth_armour_01_dead_javelin.png" left="-47" right="25" top="-7" bottom="89" />

<sprite id="legend_orc_behemoth_helmet_01" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF636C75" width="174" height="214" img="entity\orcs\legend_orc_behemoth_helmet_01.png" left="-68" right="36" top="-13" bottom="71" />
<sprite id="legend_orc_behemoth_helmet_01_damaged" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF636C75" width="174" height="214" img="entity\orcs\legend_orc_behemoth_helmet_01_damaged.png" left="-68" right="36" top="-13" bottom="71" />
<sprite id="legend_orc_behemoth_helmet_01_dead" offsetY="30" f="64F0" f1="40" f2="-20" ic="FF5B636F" width="169" height="139" img="entity\orcs\legend_orc_behemoth_helmet_01_dead.png" left="-17" right="85" top="-70" bottom="14" />

<sprite id="bust_orc_elite_armor_01" offsetY="35" ic="FF1A2028" width="174" height="214" img="entity\orcs\bust_orc_elite_armor_01.png" top="-68" bottom="48" />
<sprite id="bust_orc_elite_armor_01_damaged" offsetY="35" ic="FF1A2028" width="174" height="214" img="entity\orcs\bust_orc_elite_armor_01_damaged.png" top="-68" bottom="48" />
<sprite id="bust_orc_elite_armor_01_dead" offsetX="-5" offsetY="20" f="64FE" ic="FF202730" width="238" height="186" img="entity\orcs\bust_orc_elite_armor_01_dead.png" left="-81" right="77" top="-69" bottom="67" />
<sprite id="bust_orc_elite_armor_01_dead_arrows" offsetX="-5" offsetY="20" f="64FB" ic="FF41484D" width="238" height="186" img="entity\orcs\bust_orc_elite_armor_01_dead_arrows.png" left="-37" right="35" top="4" bottom="60" />
<sprite id="bust_orc_elite_armor_01_dead_guts" offsetX="-5" offsetY="20" f="6401" ic="FF101042" width="238" height="186" img="entity\orcs\bust_orc_elite_armor_01_dead_guts.png" left="-52" right="24" top="10" bottom="60" />
<sprite id="bust_orc_elite_armor_01_dead_javelin" offsetX="-5" offsetY="20" f="64FB" ic="FF131A27" width="238" height="186" img="entity\orcs\bust_orc_elite_armor_01_dead_javelin.png" left="-47" right="25" top="-7" bottom="89" />

<sprite id="bust_orc_elite_helmet_01" offsetY="35" ic="FF33383F" width="174" height="214" img="entity\orcs\bust_orc_elite_helmet_01.png" left="-42" right="12" top="-18" bottom="58" />
<sprite id="bust_orc_elite_helmet_01_damaged" offsetY="35" ic="FF343940" width="174" height="214" img="entity\orcs\bust_orc_elite_helmet_01_damaged.png" left="-41" right="15" top="-18" bottom="58" />
<sprite id="bust_orc_elite_helmet_01_dead" offsetX="-5" offsetY="20" f="64F0" f1="40" f2="-15" ic="FF303439" width="238" height="186" img="entity\orcs\bust_orc_elite_helmet_01_dead.png" left="10" right="76" top="-52" bottom="18" />

<sprite id="bust_orc_02_body_paint_04" offsetY="35" ic="FF868B8C" width="174" height="214" img="entity\orcs\bust_orc_02_body_paint_04.png" left="-18" right="44" top="-48" bottom="12" />
<sprite id="bust_orc_02_body_paint_04_dead" offsetX="-5" offsetY="18" f="6402" ic="FF6B7677" width="238" height="186" img="entity\orcs\bust_orc_02_body_paint_04_dead.png" left="-63" right="27" top="-45" bottom="65" />
<sprite id="bust_orc_02_body_paint_05" offsetY="35" ic="FF727F82" width="174" height="214" img="entity\orcs\bust_orc_02_body_paint_05.png" left="-35" right="47" top="-46" bottom="20" />
<sprite id="bust_orc_02_body_paint_05_dead" offsetX="-5" offsetY="18" f="6402" ic="FF5E6A6C" width="238" height="186" img="entity\orcs\bust_orc_02_body_paint_05_dead.png" left="-64" right="32" top="-47" bottom="59" />
<sprite id="bust_orc_02_body_paint_06" offsetY="35" ic="FF6D797B" width="174" height="214" img="entity\orcs\bust_orc_02_body_paint_06.png" left="-8" right="44" top="-49" bottom="13" />
<sprite id="bust_orc_02_body_paint_06_dead" offsetX="-5" offsetY="18" f="6402" ic="FF586467" width="238" height="186" img="entity\orcs\bust_orc_02_body_paint_06_dead.png" left="-65" right="45" top="-44" bottom="38" />

<sprite id="bust_orc_02_head_paint_04" offsetY="35" ic="FF7C8082" width="174" height="214" img="entity\orcs\bust_orc_02_head_paint_04.png" left="-38" right="-2" top="-3" bottom="41" />
<sprite id="bust_orc_02_head_paint_04_dead" offsetX="-5" offsetY="18" f="64FE" f1="40" f2="-10" ic="FF7B8082" width="238" height="186" img="entity\orcs\bust_orc_02_head_paint_04_dead.png" left="13" right="63" top="-43" bottom="7" />
<sprite id="bust_orc_02_head_paint_05" offsetY="35" ic="FF95A3A7" width="174" height="214" img="entity\orcs\bust_orc_02_head_paint_05.png" left="-17" right="-5" top="-3" bottom="45" />
<sprite id="bust_orc_02_head_paint_05_dead" offsetX="-5" offsetY="18" f="64FE" f1="40" f2="-10" ic="FF909DA2" width="238" height="186" img="entity\orcs\bust_orc_02_head_paint_05_dead.png" left="20" right="52" top="-40" bottom="-2" />
<sprite id="bust_orc_02_head_paint_06" offsetY="35" ic="FF8B9397" width="174" height="214" img="entity\orcs\bust_orc_02_head_paint_06.png" left="-39" right="3" top="-2" bottom="44" />
<sprite id="bust_orc_02_head_paint_06_dead" offsetX="-5" offsetY="18" f="64FE" f1="40" f2="-10" ic="FF929B9E" width="238" height="186" img="entity\orcs\bust_orc_02_head_paint_06_dead.png" left="18" right="62" top="-39" bottom="3" />

<sprite id="bust_warden_01" offsetY="35" b7="0" ic="FFBF9151" width="104" height="142" img="entity\undead\bust_warden_01.png" left="-50" right="52" top="-69" bottom="45" />
<sprite id="bust_banshee_01" offsetY="35" b7="0" ic="FFBF9151" width="104" height="142" img="entity\undead\bust_banshee_01.png" left="-37" right="65" top="-56" bottom="58" />

<sprite id="bust_direwolf_white_01_body" offsetY="35" ic="FF1B2126" width="104" height="142" img="entity\beasts\bust_direwolf_white_01_body.png" top="-62" bottom="38" />
<sprite id="bust_direwolf_white_01_body_dead" offsetX="4" offsetY="24" f="64FF" ic="FF1B1E2A" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead.png" left="-84" right="82" top="-61" bottom="59" />
<sprite id="bust_direwolf_white_01_head" offsetY="35" ic="FF242930" width="104" height="142" img="entity\beasts\bust_direwolf_white_01_head.png" left="-52" right="24" top="-46" bottom="40" />
<sprite id="bust_direwolf_white_01_head_dead" offsetX="4" offsetY="24" f="64F6" ic="FF222630" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_head_dead.png" left="-41" right="35" top="-61" bottom="7" />
<sprite id="bust_direwolf_white_head_bloodpool" offsetX="4" offsetY="24" f="6420" width="179" height="154" img="entity\beasts\bust_direwolf_white_head_bloodpool.png" left="-54" right="44" top="-69" bottom="15" />
<sprite id="bust_direwolf_white_injured" offsetY="35" ic="FF111131" width="104" height="142" img="entity\beasts\bust_direwolf_white_injured.png" left="-42" right="30" top="-36" bottom="26" />
<sprite id="bust_direwolf_white_01_body_dead_arrows" offsetX="4" offsetY="24" f="64FB" ic="FF474D52" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_arrows.png" left="-5" right="33" top="-16" bottom="32" />
<sprite id="bust_direwolf_white_01_body_dead_javelin" offsetX="4" offsetY="24" f="64FB" ic="FF151C29" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_javelin.png" left="-2" right="44" top="-11" bottom="61" />
<sprite id="bust_direwolf_white_tame_01_body" offsetY="35" ic="FF1B2126" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_01_body.png" top="-62" bottom="38" />
<sprite id="bust_direwolf_white_tame_01_body_dead" offsetX="4" offsetY="24" f="64FF" ic="FF1B1E2A" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_01_body_dead.png" left="-84" right="82" top="-61" bottom="59" />
<sprite id="bust_direwolf_white_tame_01_head" offsetY="35" ic="FF242930" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_01_head.png" left="-52" right="24" top="-46" bottom="40" />
<sprite id="bust_direwolf_white_tame_01_head_dead" offsetX="4" offsetY="24" f="64F6" ic="FF222630" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_01_head_dead.png" left="-41" right="35" top="-61" bottom="7" />
<sprite id="bust_direwolf_white_tame_01_body_dead_arrows" offsetX="4" offsetY="24" f="64FB" ic="FF474D52" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_arrows.png" left="-5" right="33" top="-16" bottom="32" />
<sprite id="bust_direwolf_white_tame_01_body_dead_javelin" offsetX="4" offsetY="24" f="64FB" ic="FF151C29" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_javelin.png" left="-2" right="44" top="-11" bottom="61" />
<sprite id="bust_direwolf_white_tame_02_body" offsetY="35" ic="FF1B2126" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_02_body.png" top="-62" bottom="38" />
<sprite id="bust_direwolf_white_tame_02_body_dead" offsetX="4" offsetY="24" f="64FF" ic="FF1B1E2A" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_02_body_dead.png" left="-84" right="82" top="-61" bottom="59" />
<sprite id="bust_direwolf_white_tame_02_head" offsetY="35" ic="FF242930" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_02_head.png" left="-52" right="24" top="-46" bottom="40" />
<sprite id="bust_direwolf_white_tame_02_head_dead" offsetX="4" offsetY="24" f="64F6" ic="FF222630" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_02_head_dead.png" left="-41" right="35" top="-61" bottom="7" />
<sprite id="bust_direwolf_white_tame_02_body_dead_arrows" offsetX="4" offsetY="24" f="64FB" ic="FF474D52" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_arrows.png" left="-5" right="33" top="-16" bottom="32" />
<sprite id="bust_direwolf_white_tame_02_body_dead_javelin" offsetX="4" offsetY="24" f="64FB" ic="FF151C29" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_javelin.png" left="-2" right="44" top="-11" bottom="61" />
<sprite id="bust_direwolf_white_tame_03_body" offsetY="35" ic="FF1B2126" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_03_body.png" top="-62" bottom="38" />
<sprite id="bust_direwolf_white_tame_03_body_dead" offsetX="4" offsetY="24" f="64FF" ic="FF1B1E2A" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_03_body_dead.png" left="-84" right="82" top="-61" bottom="59" />
<sprite id="bust_direwolf_white_tame_03_head" offsetY="35" ic="FF242930" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_03_head.png" left="-52" right="24" top="-46" bottom="40" />
<sprite id="bust_direwolf_white_tame_03_head_dead" offsetX="4" offsetY="24" f="64F6" ic="FF222630" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_03_head_dead.png" left="-41" right="35" top="-61" bottom="7" />
<sprite id="bust_direwolf_white_tame_03_body_dead_arrows" offsetX="4" offsetY="24" f="64FB" ic="FF474D52" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_arrows.png" left="-5" right="33" top="-16" bottom="32" />
<sprite id="bust_direwolf_white_tame_03_body_dead_javelin" offsetX="4" offsetY="24" f="64FB" ic="FF151C29" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_javelin.png" left="-2" right="44" top="-11" bottom="61" />
<sprite id="bust_direwolf_white_tame_04_body" offsetY="35" ic="FF1B2126" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_04_body.png" top="-62" bottom="38" />
<sprite id="bust_direwolf_white_tame_04_body_dead" offsetX="4" offsetY="24" f="64FF" ic="FF1B1E2A" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_04_body_dead.png" left="-84" right="82" top="-61" bottom="59" />
<sprite id="bust_direwolf_white_tame_04_head" offsetY="35" ic="FF242930" width="104" height="142" img="entity\beasts\bust_direwolf_white_tame_04_head.png" left="-52" right="24" top="-46" bottom="40" />
<sprite id="bust_direwolf_white_tame_04_head_dead" offsetX="4" offsetY="24" f="64F6" ic="FF222630" width="179" height="154" img="entity\beasts\bust_direwolf_white_tame_04_head_dead.png" left="-41" right="35" top="-61" bottom="7" />
<sprite id="bust_direwolf_white_tame_04_body_dead_arrows" offsetX="4" offsetY="24" f="64FB" ic="FF474D52" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_arrows.png" left="-5" right="33" top="-16" bottom="32" />
<sprite id="bust_direwolf_white_tame_04_body_dead_javelin" offsetX="4" offsetY="24" f="64FB" ic="FF151C29" width="179" height="154" img="entity\beasts\bust_direwolf_white_01_body_dead_javelin.png" left="-2" right="44" top="-11" bottom="61" />

<sprite id="bust_ghoulskin_01_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_ghoulskin_01_injured.png" left="-25" right="35" top="-44" bottom="14" />
<sprite id="bust_ghoulskin_02_head_03" offsetY="35" ic="FF31363A" width="104" height="142" img="entity\beasts\bust_ghoulskin_02_head_01.png" left="-43" right="35" top="-34" bottom="46" />
<sprite id="bust_ghoulskin_02_head_03_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF373E45" width="169" height="139" img="entity\beasts\bust_ghoulskin_02_head_01_dead.png" left="-9" right="73" top="-70" bottom="14" />
<sprite id="bust_ghoulskin_02_head_01" offsetY="35" ic="FF353C40" width="104" height="142" img="entity\beasts\bust_ghoulskin_02_head_02.png" left="-43" right="35" top="-34" bottom="48" />
<sprite id="bust_ghoulskin_02_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343A" width="169" height="139" img="entity\beasts\bust_ghoulskin_02_head_02_dead.png" left="-5" right="75" top="-69" bottom="31" />
<sprite id="bust_ghoulskin_02_head_02" offsetY="35" ic="FF32383D" width="104" height="142" img="entity\beasts\bust_ghoulskin_02_head_03.png" left="-42" right="34" top="-37" bottom="53" />
<sprite id="bust_ghoulskin_02_head_02_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2D3237" width="169" height="139" img="entity\beasts\bust_ghoulskin_02_head_03_dead.png" left="-4" right="72" top="-70" bottom="10" />
<sprite id="bust_ghoulskin_02_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_ghoulskin_02_injured.png" left="-25" right="37" top="-41" bottom="19" />
<sprite id="bust_ghoulskin_03_head_01" offsetY="35" ic="FF343C45" width="174" height="214" img="entity\beasts\bust_ghoulskin_03_head_01.png" left="-66" right="46" top="-51" bottom="63" />
<sprite id="bust_ghoulskin_03_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2A323C" width="169" height="139" img="entity\beasts\bust_ghoulskin_03_head_01_dead.png" left="-13" right="71" top="-65" bottom="21" />
<sprite id="bust_ghoulskin_03_head_02" offsetY="35" ic="FF303942" width="174" height="214" img="entity\beasts\bust_ghoulskin_03_head_02.png" left="-58" right="46" top="-51" bottom="61" />
<sprite id="bust_ghoulskin_03_head_02_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2D3540" width="169" height="139" img="entity\beasts\bust_ghoulskin_03_head_02_dead.png" left="-17" right="71" top="-70" bottom="18" />
<sprite id="bust_ghoulskin_03_head_03" offsetY="35" ic="FF2D353E" width="174" height="214" img="entity\beasts\bust_ghoulskin_03_head_03.png" left="-60" right="48" top="-48" bottom="58" />
<sprite id="bust_ghoulskin_03_head_03_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF313943" width="169" height="139" img="entity\beasts\bust_ghoulskin_03_head_03_dead.png" left="-17" right="71" top="-70" bottom="24" />
<sprite id="bust_ghoulskin_03_injured" offsetY="35" ic="FF121232" width="174" height="214" img="entity\beasts\bust_ghoulskin_03_injured.png" left="-35" right="47" top="-52" bottom="26" />
<sprite id="bust_ghoulskin_04_head_01" offsetY="35" ic="FF343D42" width="174" height="214" img="entity\beasts\bust_ghoulskin_04_head_01.png" left="-67" right="55" top="-37" bottom="61" />
<sprite id="bust_ghoulskin_04_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF323A41" width="169" height="139" img="entity\beasts\bust_ghoulskin_04_head_01_dead.png" left="-10" right="74" top="-70" bottom="28" />
<sprite id="bust_ghoulskin_04_head_02" offsetY="35" ic="FF323C41" width="174" height="214" img="entity\beasts\bust_ghoulskin_04_head_02.png" left="-57" right="49" top="-37" bottom="63" />
<sprite id="bust_ghoulskin_04_head_02_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343B" width="169" height="139" img="entity\beasts\bust_ghoulskin_04_head_02_dead.png" left="-9" right="71" top="-70" bottom="20" />
<sprite id="bust_ghoulskin_04_head_03" offsetY="35" ic="FF30393F" width="174" height="214" img="entity\beasts\bust_ghoulskin_04_head_03.png" left="-57" right="49" top="-37" bottom="61" />
<sprite id="bust_ghoulskin_04_head_03_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2F353C" width="169" height="139" img="entity\beasts\bust_ghoulskin_04_head_03_dead.png" left="-8" right="70" top="-70" bottom="20" />
<sprite id="bust_ghoulskin_04_injured" offsetY="35" ic="FF141436" width="174" height="214" img="entity\beasts\bust_ghoulskin_04_injured.png" left="-45" right="47" top="-72" bottom="24" />
<sprite id="bust_ghoulskin_body_01" offsetY="35" ic="FF2A2D2F" width="104" height="142" img="entity\beasts\bust_ghoulskin_body_01.png" left="-38" right="46" top="-56" bottom="34" />
<sprite id="bust_ghoulskin_body_01_dead" offsetX="5" offsetY="20" f="64FF" ic="FF252930" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_01_dead.png" left="-65" right="69" top="-54" bottom="52" />
<sprite id="bust_ghoulskin_body_02" offsetY="35" ic="FF303538" width="104" height="142" img="entity\beasts\bust_ghoulskin_body_02.png" left="-43" right="45" top="-50" bottom="26" />
<sprite id="bust_ghoulskin_body_02_dead" offsetX="5" offsetY="20" f="64FF" ic="FF282C35" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_02_dead.png" left="-79" right="85" top="-62" bottom="54" />
<sprite id="bust_ghoulskin_body_03" offsetY="35" ic="FF2F3435" width="174" height="214" img="entity\beasts\bust_ghoulskin_body_03.png" left="-47" right="61" top="-65" bottom="31" />
<sprite id="bust_ghoulskin_body_03_dead" offsetX="5" offsetY="20" f="64FF" ic="FF282C35" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_03_dead.png" left="-84" right="85" top="-63" bottom="61" />
<sprite id="bust_ghoulskin_body_04" offsetY="35" ic="FF313737" width="174" height="214" img="entity\beasts\bust_ghoulskin_body_04.png" left="-60" right="62" top="-69" bottom="31" />
<sprite id="bust_ghoulskin_body_04_dead" offsetX="5" offsetY="20" f="64FF" ic="FF2C303C" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_04_dead.png" left="-84" right="85" top="-68" bottom="64" />
<sprite id="bust_ghoulskin_head_01" offsetY="35" ic="FF3A3F41" width="104" height="142" img="entity\beasts\bust_ghoulskin_head_01.png" left="-37" right="17" top="-35" bottom="29" />
<sprite id="bust_ghoulskin_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF35393E" width="169" height="139" img="entity\beasts\bust_ghoulskin_head_01_dead.png" left="-3" right="61" top="-44" bottom="2" />
<sprite id="bust_ghoulskin_02_head_03_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_02_head_01_bloodpool.png" left="-35" right="77" top="-70" bottom="32" />
<sprite id="bust_ghoulskin_02_head_01_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_02_head_02_bloodpool.png" left="-27" right="85" top="-70" bottom="30" />
<sprite id="bust_ghoulskin_02_head_02_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_02_head_03_bloodpool.png" left="-22" right="70" top="-70" bottom="24" />
<sprite id="bust_ghoulskin_03_head_01_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_03_head_01_bloodpool.png" left="-29" right="73" top="-70" bottom="30" />
<sprite id="bust_ghoulskin_03_head_02_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_03_head_02_bloodpool.png" left="-29" right="79" top="-70" bottom="24" />
<sprite id="bust_ghoulskin_03_head_03_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_03_head_03_bloodpool.png" left="-34" right="80" top="-70" bottom="30" />
<sprite id="bust_ghoulskin_04_head_01_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_04_head_01_bloodpool.png" left="-27" right="81" top="-70" bottom="34" />
<sprite id="bust_ghoulskin_04_head_02_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_04_head_02_bloodpool.png" left="-26" right="78" top="-70" bottom="28" />
<sprite id="bust_ghoulskin_04_head_03_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_04_head_03_bloodpool.png" left="-26" right="72" top="-70" bottom="26" />
<sprite id="bust_ghoulskin_body_01_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF495054" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_01_dead_arrows.png" left="-16" right="22" top="-25" bottom="35" />
<sprite id="bust_ghoulskin_body_01_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF151C29" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_01_dead_javelin.png" left="2" right="48" top="-9" bottom="63" />
<sprite id="bust_ghoulskin_body_02_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF444A50" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_02_dead_arrows.png" left="-27" right="23" top="-17" bottom="37" />
<sprite id="bust_ghoulskin_body_02_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF151C29" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_02_dead_javelin.png" left="-3" right="43" top="-8" bottom="64" />
<sprite id="bust_ghoulskin_body_03_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF444A4F" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_03_dead_arrows.png" left="-30" right="18" top="-12" bottom="42" />
<sprite id="bust_ghoulskin_body_03_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF131A2A" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_03_dead_javelin.png" left="-33" right="13" top="-29" bottom="47" />
<sprite id="bust_ghoulskin_body_04_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF474E53" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_04_dead_arrows.png" left="-45" right="47" top="-2" bottom="58" />
<sprite id="bust_ghoulskin_body_04_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF13192A" width="169" height="139" img="entity\beasts\bust_ghoulskin_body_04_dead_javelin.png" left="-11" right="33" top="-16" bottom="60" />
<sprite id="bust_ghoulskin_head_01_bloodpool" offsetX="5" offsetY="20" f="6420" f1="30" f2="-15" width="169" height="139" img="entity\beasts\bust_ghoulskin_head_01_bloodpool.png" left="-11" right="65" top="-50" bottom="10" />
<sprite id="bust_stollwurm_body_01" offsetX="-2" offsetY="45" ic="FF24554E" width="104" height="142" img="entity\beasts\bust_stollwurm_body_01.png" left="-39" right="47" top="-69" bottom="71" />
<sprite id="bust_stollwurm_body_01_dead" offsetX="5" offsetY="20" f="64FF" ic="FF295850" width="179" height="154" img="entity\beasts\bust_stollwurm_body_01_dead.png" left="-74" right="76" top="-50" bottom="48" />
<sprite id="bust_stollwurm_body_01_injured" offsetX="-2" offsetY="45" ic="FF5E9C89" width="104" height="142" img="entity\beasts\bust_stollwurm_body_01_injured.png" left="-48" right="44" top="-55" bottom="69" />
<sprite id="bust_stollwurm_head_01" offsetX="-2" offsetY="45" ic="FF315B61" width="104" height="142" img="entity\beasts\bust_stollwurm_head_01.png" left="-52" right="18" top="-34" bottom="64" />
<sprite id="bust_stollwurm_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="-5" f2="-25" ic="FF315E5F" width="179" height="154" img="entity\beasts\bust_stollwurm_head_01_dead.png" left="-70" right="30" top="-47" bottom="11" />
<sprite id="bust_stollwurm_tail_01" offsetY="35" ic="FF265651" width="104" height="142" img="entity\beasts\bust_stollwurm_tail_01.png" left="-38" right="44" top="-51" bottom="53" />
<sprite id="bust_stollwurm_tail_01_dead" offsetX="5" offsetY="20" f="6403" ic="FF28534D" width="179" height="154" img="entity\beasts\bust_stollwurm_tail_01_dead.png" left="-65" right="59" top="-36" bottom="44" />
<sprite id="bust_stollwurm_tail_01_injured" offsetY="35" ic="FF589B7A" width="104" height="142" img="entity\beasts\bust_stollwurm_tail_01_injured.png" left="-24" right="30" top="-45" bottom="53" />
<sprite id="bust_stollwurm_head_01_bloodpool" offsetX="5" offsetY="20" f="6420" f1="-5" f2="-25" width="179" height="154" img="entity\beasts\bust_stollwurm_head_01_bloodpool.png" left="-78" right="32" top="-61" bottom="7" />
<sprite id="bust_stollwurm_body_01_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF474C4F" width="179" height="154" img="entity\beasts\bust_stollwurm_body_01_dead_arrows.png" left="-31" right="47" top="-2" bottom="48" />
<sprite id="bust_stollwurm_body_01_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF141B27" width="179" height="154" img="entity\beasts\bust_stollwurm_body_01_dead_javelin.png" left="-55" right="41" top="13" bottom="75" />

<sprite id="basilisk_drone_01" offsetX="-15" offsetY="45" ic="FF24554E" width="104" height="142" img="entity\beasts\basilisk_drone_01.png" />
<sprite id="basilisk_drone_head_01" offsetX="-15" offsetY="45" ic="FF315B61" width="104" height="142" img="entity\beasts\basilisk_drone_head_01.png" />
<sprite id="basilisk_drone_01_injured" offsetX="-15" offsetY="45" ic="FF5E9C89" width="104" height="142" img="entity\beasts\basilisk_drone_01_injured.png" />
<sprite id="basilisk_drone_01_dead" offsetX="5" offsetY="20" f="64FF" ic="FF295850" width="179" height="154" img="entity\beasts\basilisk_drone_01_dead.png" left="-74" right="76" top="-50" bottom="48" />
<sprite id="basilisk_drone_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="-5" f2="-25" ic="FF315E5F" width="179" height="154" img="entity\beasts\basilisk_drone_head_01_dead.png" left="-70" right="30" top="-47" bottom="11" />
<sprite id="basilisk_drone_head_01_dead_bloodpool" offsetX="5" offsetY="20" f="6420" f1="-5" f2="-25" width="179" height="154" img="entity\beasts\basilisk_drone_head_01_dead_bloodpool.png" left="-78" right="32" top="-61" bottom="7" />
<sprite id="basilisk_drone_01_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF474C4F" width="179" height="154" img="entity\beasts\bear_01_dead_arrows.png" left="-31" right="47" top="-2" bottom="48" />
<sprite id="basilisk_drone_01_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF141B27" width="179" height="154" img="entity\beasts\bear_01_dead_javelin.png" left="-55" right="41" top="13" bottom="75" />

<sprite id="basilisk_sentry_01" offsetX="-15" offsetY="45" ic="FF24554E" width="104" height="142" img="entity\beasts\basilisk_sentry_01.png" />
<sprite id="basilisk_sentry_head_01" offsetX="-15" offsetY="45" ic="FF315B61" width="104" height="142" img="entity\beasts\basilisk_sentry_head_01.png" />
<sprite id="basilisk_sentry_01_injured" offsetX="-15" offsetY="45" ic="FF5E9C89" width="104" height="142" img="entity\beasts\basilisk_sentry_01_injured.png" />
<sprite id="basilisk_sentry_01_dead" offsetX="5" offsetY="20" f="64FF" ic="FF295850" width="179" height="154" img="entity\beasts\basilisk_sentry_01_dead.png" left="-74" right="76" top="-50" bottom="48" />
<sprite id="basilisk_sentry_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="-5" f2="-25" ic="FF315E5F" width="179" height="154" img="entity\beasts\basilisk_sentry_head_01_dead.png" left="-70" right="30" top="-47" bottom="11" />
<sprite id="basilisk_sentry_head_01_dead_bloodpool" offsetX="5" offsetY="20" f="6420" f1="-5" f2="-25" width="179" height="154" img="entity\beasts\basilisk_sentry_head_01_dead_bloodpool.png" left="-78" right="32" top="-61" bottom="7" />
<sprite id="basilisk_sentry_01_dead_arrows" offsetX="5" offsetY="20" f="64FB" ic="FF474C4F" width="179" height="154" img="entity\beasts\bear_01_dead_arrows.png" left="-31" right="47" top="-2" bottom="48" />
<sprite id="basilisk_sentry_01_dead_javelin" offsetX="5" offsetY="20" f="64FB" ic="FF141B27" width="179" height="154" img="entity\beasts\bear_01_dead_javelin.png" left="-55" right="41" top="13" bottom="75" />

<sprite id="bust_unhold_rock_grass_injured" offsetX="-5" offsetY="35" ic="FF181946" width="174" height="214" img="entity\beasts\bust_unhold_rock_grass_injured.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_grass_body_01" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_rock_grass_body_01.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_grass_body_01_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_rock_grass_body_dead.png" left="-83" right="79" top="-70" bottom="62" />
<sprite id="bust_unhold_rock_grass_head_01" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_rock_grass_head_01.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_grass_head_01_dead" offsetY="30" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_rock_grass_head_01_dead.png" left="-25" right="91" top="-86" bottom="40" />
<sprite id="bust_unhold_rock_grass_head_01_dead_bloodpool" offsetY="30" f="64F6" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_rock_head_02_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_rock_grass_body_01_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_rock_grass_body_01_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />
<sprite id="bust_unhold_rock_grass_body_02" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_rock_grass_body_02.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_grass_body_02_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_rock_grass_body_dead.png" left="-83" right="79" top="-70" bottom="62" />
<sprite id="bust_unhold_rock_grass_head_02" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_rock_grass_head_02.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_grass_head_02_dead" offsetY="30" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_rock_grass_head_02_dead.png" left="-25" right="91" top="-86" bottom="40" />
<sprite id="bust_unhold_rock_grass_head_02_dead_bloodpool" offsetY="30" f="64F6" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_rock_head_02_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_rock_grass_body_02_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_rock_grass_body_02_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />

<sprite id="bust_unhold_rock_swamp_injured" offsetX="-5" offsetY="35" ic="FF181946" width="174" height="214" img="entity\beasts\bust_unhold_rock_swamp_injured.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_swamp_body_01" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_rock_swamp_body_01.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_swamp_body_01_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_rock_swamp_body_dead.png" left="-84" right="85" top="-70" bottom="62" />
<sprite id="bust_unhold_rock_swamp_head_01" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_rock_swamp_head_01.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_swamp_head_01_dead" offsetY="30" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_rock_swamp_head_01_dead.png" left="-25" right="91" top="-86" bottom="40" />
<sprite id="bust_unhold_rock_swamp_head_01_dead_bloodpool" offsetY="30" f="64F6" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_rock_head_02_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_rock_swamp_body_01_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_rock_swamp_body_01_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />
<sprite id="bust_unhold_rock_swamp_body_02" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_rock_swamp_body_02.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_swamp_body_02_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_rock_swamp_body_dead.png" left="-84" right="85" top="-70" bottom="62" />
<sprite id="bust_unhold_rock_swamp_head_02" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_rock_swamp_head_02.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_swamp_head_02_dead" offsetY="30" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_rock_swamp_head_02_dead.png" left="-25" right="91" top="-86" bottom="40" />
<sprite id="bust_unhold_rock_swamp_head_02_dead_bloodpool" offsetY="30" f="64F6" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_rock_head_02_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_rock_swamp_body_02_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_rock_swamp_body_02_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />

<sprite id="bust_unhold_rock_winter_injured" offsetX="-5" offsetY="35" ic="FF181946" width="174" height="214" img="entity\beasts\bust_unhold_rock_winter_injured.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_winter_body_01" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_rock_winter_body_01.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_winter_body_01_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_rock_winter_body_dead.png" left="-80" right="82" top="-70" bottom="62" />
<sprite id="bust_unhold_rock_winter_head_01" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_rock_winter_head_01.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_winter_head_01_dead" offsetY="30" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_rock_winter_head_01_dead.png" left="-25" right="91" top="-86" bottom="40" />
<sprite id="bust_unhold_rock_winter_head_01_dead_bloodpool" offsetY="30" f="64F6" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_rock_head_02_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_rock_winter_body_01_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_rock_winter_body_01_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />
<sprite id="bust_unhold_rock_winter_body_02" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_rock_winter_body_02.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_winter_body_02_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_rock_winter_body_dead.png" left="-80" right="82" top="-70" bottom="62" />
<sprite id="bust_unhold_rock_winter_head_02" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_rock_winter_head_02.png" left="-86" right="70" top="-67" bottom="77" />
<sprite id="bust_unhold_rock_winter_head_02_dead" offsetY="30" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_rock_winter_head_02_dead.png" left="-25" right="91" top="-86" bottom="40" />
<sprite id="bust_unhold_rock_winter_head_02_dead_bloodpool" offsetY="30" f="64F6" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_rock_head_02_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_rock_winter_body_02_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_rock_winter_body_02_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />
<sprite id="bust_spider_redback_body_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_redback_body_01.png" left="-41" right="71" top="-53" bottom="43" />
<sprite id="bust_spider_redback_body_01_dead" offsetY="30" f="64FF" ic="FF1A262B" width="169" height="139" img="entity\beasts\bust_spider_redback_body_01_dead.png" left="-71" right="81" top="-64" bottom="50" />
<sprite id="bust_spider_redback_body_02" offsetY="35" ic="FF212E37" width="174" height="214" img="entity\beasts\bust_spider_redback_body_02.png" left="-41" right="71" top="-53" bottom="43" />
<sprite id="bust_spider_redback_body_03" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_redback_body_03.png" left="-41" right="71" top="-53" bottom="43" />
<sprite id="bust_spider_redback_body_04" offsetY="35" ic="FF19232B" width="174" height="214" img="entity\beasts\bust_spider_redback_body_04.png" left="-41" right="71" top="-53" bottom="43" />
<sprite id="bust_spider_redback_head_01" offsetY="35" ic="FF25394B" width="174" height="214" img="entity\beasts\bust_spider_redback_head_01.png" left="-39" right="5" top="-64" bottom="-12" />
<sprite id="bust_spider_redback_head_01_dead" offsetY="30" f="64F6" f1="30" f2="-25" ic="FF20313D" width="169" height="139" img="entity\beasts\bust_spider_redback_head_01_dead.png" left="2" right="66" top="-62" bottom="6" />
<sprite id="bust_spider_redback_legs_front" offsetY="35" ic="FF171C20" width="174" height="214" img="entity\beasts\bust_spider_redback_front.png" left="-7" right="61" top="-54" bottom="16" />
<sprite id="bust_spider_redback_legs_back" offsetY="35" ic="FF12171C" width="174" height="214" img="entity\beasts\bust_spider_redback_legs_back.png" left="-47" right="17" top="-52" bottom="32" />
<sprite id="bust_spider_cluster_body_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_cluster_body_01.png" left="-54" right="58" top="-65" bottom="31" />
<sprite id="bust_spider_cluster_body_01_wounded" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_cluster_body_01_wounded.png" left="-54" right="58" top="-65" bottom="31" />
<sprite id="bust_spider_cluster_body_01_dead" offsetY="30" f="64FF" ic="FF1A262B" width="169" height="139" img="entity\beasts\bust_spider_cluster_body_01_dead.png" left="-71" right="81" top="-64" bottom="50" />
<sprite id="bust_spider_soldier_legs_back" offsetY="35" ic="FF1C272E" width="174" height="214" img="entity\beasts\bust_spider_soldier_legs_back.png" left="-47" right="16" top="-51" bottom="32" />
<sprite id="bust_spider_soldier_head_01" offsetY="35" ic="FF253B4B" width="174" height="214" img="entity\beasts\bust_spider_soldier_head_01.png" left="-50" right="8" top="-83" bottom="-12" />
<sprite id="bust_spider_soldier_legs_front" offsetY="35" ic="FF202A31" width="174" height="214" img="entity\beasts\bust_spider_soldier_legs_front.png" left="-7" right="60" top="-53" bottom="16" />
<sprite id="bust_spider_soldier_head_01_dead" offsetY="30" f="6401" f1="30" f2="-25" ic="FF273B46" width="169" height="139" img="entity\beasts\bust_spider_soldier_head_01_dead.png" left="10" right="74" top="-69" bottom="-2" />

<sprite id="bust_spider_leaper_legs_back" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_leaper_legs_back.png" left="-66" right="66" top="-66" bottom="65" />
<sprite id="bust_spider_leaper_body_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_leaper_body_01.png" left="-66" right="66" top="-66" bottom="65" />
<sprite id="bust_spider_leaper_head_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_leaper_head_01.png" left="-66" right="66" top="-66" bottom="65" />
<sprite id="bust_spider_leaper_legs_front" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_leaper_legs_front.png" left="-66" right="66" top="-66" bottom="65" />
<sprite id="bust_spider_leaper_01_injured" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_leaper_01_injured.png" left="-66" right="66" top="-66" bottom="65" />
<sprite id="bust_spider_weaver_legs_back" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_weaver_legs_back.png" left="-64" right="63" top="-72" bottom="71" />
<sprite id="bust_spider_weaver_body_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_weaver_body_01.png" left="-64" right="63" top="-72" bottom="71" />
<sprite id="bust_spider_weaver_body_01_web" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_weaver_body_01_web.png" left="-64" right="63" top="-72" bottom="71" />
<sprite id="bust_spider_weaver_head_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_weaver_head_01.png" left="-64" right="63" top="-72" bottom="71" />
<sprite id="bust_spider_weaver_legs_front" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_weaver_legs_front.png" left="-64" right="63" top="-72" bottom="71" />
<sprite id="bust_spider_weaver_01_injured" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_weaver_01_injured.png" left="-64" right="63" top="-72" bottom="71" />
<sprite id="bust_spider_queen_legs_back" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_legs_back.png" left="-88" right="87" top="-108" bottom="108" />
<sprite id="bust_spider_queen_body_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_body_01.png" left="-88" right="87" top="-108" bottom="108" />
<sprite id="bust_spider_queen_body_02" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_body_02.png" left="-88" right="87" top="-108" bottom="108" />
<sprite id="bust_spider_queen_head_01" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_head_01.png" left="-88" right="87" top="-108" bottom="108" />
<sprite id="bust_spider_queen_head_02" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_head_02.png" left="-88" right="87" top="-108" bottom="108" />
<sprite id="bust_spider_queen_legs_front" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_legs_front.png" left="-88" right="87" top="-108" bottom="108" />
<sprite id="bust_spider_queen_01_injured" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_01_injured.png" left="-87" right="87" top="-104" bottom="105" />
<sprite id="bust_spider_queen_02_injured" offsetY="35" ic="FF212E38" width="174" height="214" img="entity\beasts\bust_spider_queen_02_injured.png" left="-87" right="87" top="-104" bottom="105" />
<sprite id="bust_spider_leaper_body_01_dead" offsetY="30" f="6403" ic="FF1A262B" width="169" height="139" img="entity\beasts\bust_spider_leaper_body_01_dead.png" left="-73" right="73" top="-66" bottom="65" />
<sprite id="bust_spider_weaver_body_01_dead" offsetY="30" f="6403" ic="FF1A262B" width="169" height="139" img="entity\beasts\bust_spider_weaver_body_01_dead.png" left="-72" right="71" top="-57" bottom="57" />
<sprite id="bust_spider_queen_body_01_dead" offsetY="30" f="6403" ic="FF1A262B" width="169" height="139" img="entity\beasts\bust_spider_queen_body_01_dead.png" left="-92" right="92" top="-76" bottom="75" />
<sprite id="bust_spider_leaper_head_01_dead" offsetY="30" f="6401" f1="30" f2="-25" ic="FF20313D" width="169" height="139" img="entity\beasts\bust_spider_leaper_head_01_dead.png" left="-2" right="70" top="-60" bottom="3" />
<sprite id="bust_spider_queen_head_01_dead" offsetY="30" f="6401" f1="30" f2="-25" ic="FF20313D" width="169" height="139" img="entity\beasts\bust_spider_queen_head_01_dead.png" left="-10" right="79" top="-73" bottom="17" />
<sprite id="bust_spider_queen_head_02_dead" offsetY="30" f="6401" f1="30" f2="-25" ic="FF20313D" width="169" height="139" img="entity\beasts\bust_spider_queen_head_02_dead.png" left="-10" right="79" top="-73" bottom="17" />
<sprite id="bust_spider_weaver_head_01_dead" offsetY="30" f="6401" f1="30" f2="-25" ic="FF20313D" width="169" height="139" img="entity\beasts\bust_spider_weaver_head_01_dead.png" left="-72" right="71" top="-57" bottom="57" />

<sprite id="bust_alp_human_body_01" offsetY="35" ic="FF4D719A" width="104" height="142" img="entity\beasts\bust_alp_human_body_01.png" top="-48" bottom="10" />
<sprite id="bust_alp_human_body_02" offsetY="35" ic="FF4D719B" width="104" height="142" img="entity\beasts\bust_alp_human_body_02.png" left="-42" right="40" top="-50" bottom="10" />
<sprite id="bust_alp_human_head_01" offsetY="35" ic="FF5B7CAD" width="104" height="142" img="entity\beasts\bust_alp_human_head_01.png" left="-21" right="29" top="-21" bottom="47" />
<sprite id="bust_alp_human_head_02" offsetY="35" ic="FF5C7CAC" width="104" height="142" img="entity\beasts\bust_alp_human_head_02.png" left="-20" right="32" top="-19" bottom="47" />
<sprite id="bust_alp_human_head_03" offsetY="35" ic="FF5E81B0" width="104" height="142" img="entity\beasts\bust_alp_human_head_03.png" left="-26" right="38" top="-18" bottom="48" />

<sprite id="bust_alp_snake_01" offsetY="35" ic="FF324E61" width="340" height="558" img="entity\beasts\bust_alp_snake_01.png" left="-93" right="59" top="-63" bottom="75" />
<sprite id="bust_alp_snake_02" offsetY="35" ic="FF354D5D" width="340" height="558" img="entity\beasts\bust_alp_snake_02.png" left="-78" right="72" top="-49" bottom="75" />
<sprite id="alp_snake_ensnare_back" offsetY="30" ic="FF2D424E" width="340" height="558" img="entity\beasts\alp_snake_ensnare_back.png" left="-49" right="81" />
<sprite id="alp_snake_ensnare_front" offsetY="30" ic="FF2E414D" width="340" height="558" img="entity\beasts\alp_snake_ensnare_front.png" left="-56" right="106" top="-69" bottom="49" />

<sprite id="bust_lamia_body_01" offsetY="35" ic="FF2B4067" width="174" height="214" img="entity\beasts\bust_lamia_body_01.png" left="-58" right="89" top="-48" bottom="93" />
<sprite id="bust_lamia_body_01_injured" offsetY="35" ic="FF121D5B" width="174" height="214" img="entity\beasts\bust_lamia_body_01_injured.png" left="-58" right="89" top="-48" bottom="93" />
<sprite id="bust_lamia_tail" offsetY="35" ic="FF1A2339" width="174" height="214" img="entity\beasts\bust_lamia_tail.png" left="-58" right="89" top="-48" bottom="93" />
<sprite id="bust_lamia_tailhug_back" offsetY="35" ic="FF1D345B" width="174" height="214" img="entity\beasts\bust_lamia_tailhug_back.png" left="-68" right="68" top="-55" bottom="39" />
<sprite id="bust_lamia_tailhug_front" offsetY="35" ic="FF233D67" width="174" height="214" img="entity\beasts\bust_lamia_tailhug_front.png" left="-68" right="68" top="-55" bottom="39" />
<sprite id="bust_lamia_head_01" offsetY="35" ic="FF2F4468" width="174" height="214" img="entity\beasts\bust_lamia_head_01.png" left="-58" right="89" top="-48" bottom="93" />
<sprite id="bust_lamia_head_02" offsetY="35" ic="FF2C4063" width="174" height="214" img="entity\beasts\bust_lamia_head_02.png" left="-58" right="89" top="-48" bottom="93" />
<sprite id="bust_lamia_head_injured" offsetY="35" ic="FF0F1849" width="174" height="214" img="entity\beasts\bust_lamia_head_injured.png" left="-58" right="89" top="-48" bottom="93" />
<sprite id="bust_lamia_body_dead" offsetY="12" f="64FF" ic="FF273A62" img="entity\beasts\bust_lamia_body_dead.png" left="-88" right="89" />
<sprite id="bust_lamia_head_dead" offsetY="12" f="64F6" f1="-15" f2="-15" ic="FF2F4871" img="entity\beasts\bust_lamia_head_dead.png" left="-88" right="89" />

<sprite id="bust_alp_kraken_tentacle_01" offsetY="35" ic="FF314553" width="340" height="558" img="entity\beasts\bust_alp_kraken_tentacle_01.png" left="-73" right="57" top="-44" bottom="82" />
<sprite id="bust_alp_kraken_tentacle_02" offsetY="35" ic="FF32435D" width="340" height="558" img="entity\beasts\bust_alp_kraken_tentacle_02.png" left="-81" right="57" top="-44" bottom="82" />

<sprite id="bust_alp_direwolf_01_body" offsetY="35" ic="FF1B2126" width="104" height="142" img="entity\beasts\bust_alp_direwolf_01_body.png" top="-62" bottom="38" />
<sprite id="bust_alp_direwolf_01_head" offsetY="35" ic="FF242930" width="104" height="142" img="entity\beasts\bust_alp_direwolf_01_head.png" left="-52" right="24" top="-46" bottom="40" />
<sprite id="bust_alp_direwolf_02_body" offsetY="35" ic="FF1D2128" width="104" height="142" img="entity\beasts\bust_alp_direwolf_02_body.png" left="-50" right="53" top="-60" bottom="42" />
<sprite id="bust_alp_direwolf_02_head" offsetY="35" ic="FF293140" width="104" height="142" img="entity\beasts\bust_alp_direwolf_02_head.png" left="-52" right="20" top="-47" bottom="43" />
<sprite id="bust_alp_direwolf_03_body" offsetY="35" ic="FF191B1F" width="104" height="142" img="entity\beasts\bust_alp_direwolf_03_body.png" top="-62" bottom="40" />
<sprite id="bust_alp_direwolf_03_head" offsetY="35" ic="FF2A333D" width="104" height="142" img="entity\beasts\bust_alp_direwolf_03_head.png" left="-52" right="20" top="-33" bottom="43" />

<sprite id="bust_demonalp_01_injured" offsetY="35" ic="FF242636" img="entity\beasts\bust_demonalp_01_injured.png" left="-56" right="56" top="-61" bottom="62" />
<sprite id="bust_demonalp_body_01" offsetY="35" ic="FF697792" img="entity\beasts\bust_demonalp_body_01.png" left="-58" right="58" top="-70" bottom="70" />
<sprite id="bust_demonalp_body_01_dead" offsetY="20" f="64FF" ic="FF515C75" img="entity\beasts\bust_demonalp_body_01_dead.png" left="-72" right="80" top="-61" bottom="39" />
<sprite id="bust_demonalp_head_01" offsetY="35" ic="FF6E819D" img="entity\beasts\bust_demonalp_head_01.png" left="-58" right="58" top="-70" bottom="70" />
<sprite id="bust_demonalp_head_01_dead" offsetY="20" f="6401" f1="30" f2="-25" ic="FF61718A" img="entity\beasts\bust_demonalp_head_01_dead.png" left="-17" right="59" top="-58" bottom="6" />
<sprite id="bust_demonalp_head_01_bloodpool" offsetY="20" f="6420" f1="30" f2="-25" img="entity\beasts\bust_demonalp_head_01_dead_bloodpool.png" left="-3" right="59" top="-66" bottom="0" />
<sprite id="bust_demonalp_head_02" offsetY="35" ic="FF7284A0" img="entity\beasts\bust_demonalp_head_02.png" left="-58" right="58" top="-70" bottom="70" />
<sprite id="bust_demonalp_head_02_dead" offsetY="20" f="6401" f1="30" f2="-25" ic="FF677792" img="entity\beasts\bust_demonalp_head_02_dead.png" left="-4" right="60" top="-68" bottom="14" />
<sprite id="bust_demonalp_head_02_bloodpool" offsetY="20" f="6420" f1="30" f2="-25" img="entity\beasts\bust_demonalp_head_02_dead_bloodpool.png" left="-2" right="58" top="-60" bottom="18" />
<sprite id="bust_demonalp_head_03" offsetY="35" ic="FF788BA4" img="entity\beasts\bust_demonalp_head_03.png" left="-58" right="58" top="-70" bottom="70" />
<sprite id="bust_demonalp_head_03_dead" offsetY="20" f="6401" f1="30" f2="-25" ic="FF6D7D95" img="entity\beasts\bust_demonalp_head_03_dead.png" left="-21" right="67" top="-61" bottom="13" />
<sprite id="bust_demonalp_head_03_bloodpool" offsetY="20" f="6420" f1="30" f2="-25" img="entity\beasts\bust_demonalp_head_03_dead_bloodpool.png" left="-9" right="63" top="-66" bottom="10" />

<sprite id="bust_hexenleader_head_01" offsetY="35" ic="FF566984" width="140" height="248" img="entity\beasts\bust_hexenleader_head_01.png" left="-42" right="14" top="-28" bottom="40" />
<sprite id="bust_hexenleader_head_01_dead" offsetX="-6" offsetY="6" f="64F6" f1="-5" f2="-10" ic="FF52627F" width="179" height="154" img="entity\beasts\bust_hexenleader_head_01_dead.png" left="-42" right="26" top="-33" bottom="27" />
<sprite id="bust_hexenleader_head_01_bloodpool" offsetY="20" f="6420" f1="30" f2="-25" width="169" height="139" img="entity\beasts\bust_hexenleader_head_01_bloodpool.png" left="-9" right="63" top="-66" bottom="10" />
<sprite id="bust_hexenleader_head_02" offsetY="35" ic="FF566984" width="140" height="248" img="entity\beasts\bust_hexenleader_head_02.png" left="-42" right="14" top="-28" bottom="40" />
<sprite id="bust_hexenleader_head_02_dead" offsetX="-6" offsetY="6" f="64F6" f1="-5" f2="-10" ic="FF52627F" width="179" height="154" img="entity\beasts\bust_hexenleader_head_02_dead.png" left="-42" right="26" top="-33" bottom="27" />
<sprite id="bust_hexenleader_head_02_bloodpool" offsetY="20" f="6420" f1="30" f2="-25" width="169" height="139" img="entity\beasts\bust_hexenleader_head_02_bloodpool.png" left="-9" right="63" top="-66" bottom="10" />
<sprite id="bust_hexenleader_head_03" offsetY="35" ic="FF566984" width="140" height="248" img="entity\beasts\bust_hexenleader_head_03.png" left="-42" right="14" top="-28" bottom="40" />
<sprite id="bust_hexenleader_head_03_dead" offsetX="-6" offsetY="6" f="64F6" f1="-5" f2="-10" ic="FF52627F" width="179" height="154" img="entity\beasts\bust_hexenleader_head_03_dead.png" left="-42" right="26" top="-33" bottom="27" />
<sprite id="bust_hexenleader_head_03_bloodpool" offsetY="20" f="6420" f1="30" f2="-25" width="169" height="139" img="entity\beasts\bust_hexenleader_head_03_bloodpool.png" left="-9" right="63" top="-66" bottom="10" />

<sprite id="bust_hexenleader_body_01" offsetY="35" ic="FF1A1C1F" width="140" height="248" img="entity\beasts\bust_hexenleader_body_01.png" top="-66" bottom="36" />
<sprite id="bust_hexenleader_body_01_damaged" offsetY="35" ic="FF1B1F24" width="140" height="248" img="entity\beasts\bust_hexenleader_body_01_damaged.png" left="-47" right="51" top="-66" bottom="36" />
<sprite id="bust_hexenleader_body_01_dead" offsetX="-6" offsetY="6" f="64FF" ic="FF1C2029" width="179" height="154" img="entity\beasts\bust_hexenleader_body_01_dead.png" left="-60" right="66" top="-55" bottom="65" />
<sprite id="bust_hexenleader_body_01_dead_arrows" offsetY="20" f="64FB" ic="FF40484C" width="169" height="139" img="entity\beasts\bust_hexenleader_body_01_dead_arrows.png" left="-30" right="26" top="-15" bottom="37" />
<sprite id="bust_hexenleader_body_01_dead_javelin" offsetY="20" f="64FB" ic="FF151C29" width="169" height="139" img="entity\beasts\bust_hexenleader_body_01_dead_javelin.png" left="7" right="35" top="-10" bottom="48" />

<sprite id="bust_schrat_green_01_injured" offsetX="-5" offsetY="35" ic="FF36586C" width="174" height="214" img="entity\beasts\bust_schrat_green_01_injured.png" left="-32" right="50" top="-47" bottom="23" />
<sprite id="bust_schrat_green_body_01" offsetX="-5" offsetY="35" f="64FF" ic="FF1E384E" width="174" height="214" img="entity\beasts\bust_schrat_green_body_01.png" left="-65" right="77" top="-57" bottom="95" />
<sprite id="bust_schrat_green_body_01_dead" offsetY="35" f="64FF" ic="FF1D344A" width="185" height="157" img="entity\beasts\bust_schrat_green_body_01_dead.png" left="-91" right="93" top="-79" bottom="73" />
<sprite id="bust_schrat_green_body_01_dead_arrows" offsetY="35" f="64FB" ic="FF40484C" width="185" height="157" img="entity\beasts\bust_schrat_green_body_01_dead_arrows.png" left="-36" right="20" top="-9" bottom="43" />
<sprite id="bust_schrat_green_body_01_dead_javelin" offsetY="35" f="64FB" ic="FF151C29" width="185" height="157" img="entity\beasts\bust_schrat_green_body_01_dead_javelin.png" left="8" right="36" top="12" bottom="70" />
<sprite id="bust_schrat_green_body_small_01" offsetY="35" ic="FF253A56" width="174" height="214" img="entity\beasts\bust_schrat_green_body_small_01.png" left="-35" right="25" />
<sprite id="bust_schrat_green_body_small_01_dead" offsetY="20" f="64FF" ic="FF253D58" width="185" height="157" img="entity\beasts\bust_schrat_green_body_small_01_dead.png" left="-42" right="60" top="-61" bottom="21" />
<sprite id="bust_schrat_green_body_small_01_injured" offsetY="35" ic="FF273E59" width="174" height="214" img="entity\beasts\bust_schrat_green_body_small_01_injured.png" left="-31" right="25" top="-44" bottom="48" />
<sprite id="bust_schrat_green_head_01" offsetX="-5" offsetY="35" ic="FF203653" width="174" height="214" img="entity\beasts\bust_schrat_green_head_01.png" left="-58" right="38" top="-16" bottom="98" />
<sprite id="bust_schrat_green_head_01_dead" offsetY="35" f="64F6" ic="FF1E324C" width="185" height="157" img="entity\beasts\bust_schrat_green_head_01_dead.png" left="-31" right="93" top="-70" bottom="28" />
<sprite id="bust_schrat_green_head_02" offsetX="-5" offsetY="35" ic="FF20334C" width="174" height="214" img="entity\beasts\bust_schrat_green_head_02.png" left="-50" right="38" top="-15" bottom="107" />
<sprite id="bust_schrat_green_head_02_dead" offsetY="35" f="64F6" ic="FF223650" width="185" height="157" img="entity\beasts\bust_schrat_green_head_02_dead.png" left="-23" right="93" top="-65" bottom="33" />
<sprite id="bust_schrat_green_head_small_01_dead" offsetY="20" f="64F6" ic="FF243957" width="185" height="157" img="entity\beasts\bust_schrat_green_head_small_01_dead.png" left="10" right="54" top="-61" bottom="-11" />
<sprite id="bust_schrat_green_shield_01" offsetY="35" ic="FF253C59" width="174" height="214" img="entity\beasts\bust_schrat_green_shield_01.png" left="12" right="72" top="-54" bottom="24" />
<sprite id="bust_schrat_green_shield_01_damaged" offsetY="35" ic="FF273F5C" width="174" height="214" img="entity\beasts\bust_schrat_green_shield_01_damaged.png" left="12" right="72" top="-54" bottom="24" />
<sprite id="bust_schrat_green_shield_01_dead" offsetY="35" ic="FF253B58" width="185" height="157" img="entity\beasts\bust_schrat_green_shield_01_dead.png" left="-9" right="75" top="-24" bottom="36" />

<sprite id="bust_vampire_lord_body_03" offsetY="35" ic="FF313E48" width="104" height="142" img="entity\undead\bust_vampire_lord_body_03.png" left="-40" right="52" top="-51" bottom="23" />
<sprite id="bust_vampire_lord_body_02" offsetY="35" ic="FF3F5061" width="104" height="142" img="entity\undead\bust_vampire_lord_body_02.png" left="-40" right="52" top="-50" bottom="46" />
<sprite id="bust_vampire_lord_body_01" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\bust_vampire_lord_body_01.png" left="-42" right="40" top="-49" bottom="9" />
<sprite id="bust_vampire_lord_head_04" offsetY="35" ic="FF495564" width="44" height="74" img="entity\undead\bust_vampire_lord_head_04.png" left="-17" right="27" top="-30" bottom="44" />
<sprite id="bust_vampire_lord_head_03" offsetY="35" ic="FF323E47" width="104" height="142" img="entity\undead\bust_vampire_lord_head_03.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_vampire_lord_head_02" offsetY="35" ic="FF3E4C5A" width="104" height="142" img="entity\undead\bust_vampire_lord_head_02.png" left="-17" right="29" top="-12" bottom="48" />
<sprite id="bust_vampire_lord_head_01" offsetY="35" ic="FF495564" width="104" height="142" img="entity\undead\bust_vampire_lord_head_01.png" left="-17" right="27" top="-30" bottom="44" />
<sprite id="bust_vampire_lord_dead" offsetY="12" f="64FF" ic="FF465E6A" img="entity\undead\bust_vampire_lord_dead.png" left="-58" right="59" />
<sprite id="bust_vampire_lady_head_01" offsetY="35" ic="FF495564" width="104" height="142" img="entity\undead\bust_vampire_lady_head_01.png" left="-24" right="28" top="-22" bottom="45" />
<sprite id="bust_vampire_lady_head_02" offsetY="35" ic="FF495564" width="104" height="142" img="entity\undead\bust_vampire_lady_head_02.png" left="-24" right="28" top="-22" bottom="45" />
<sprite id="bust_vampire_lady_body_01" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\bust_vampire_lady_body_01.png" left="-42" right="40" top="-49" bottom="9" />
<sprite id="bust_vampire_lady_body_02" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\bust_vampire_lady_body_02.png" left="-42" right="40" top="-49" bottom="9" />
<sprite id="hair_black_zombie_lady_01" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\hair_zombie_lady_black_01.png" left="-28" right="28" top="-11" bottom="57" />
<sprite id="hair_black_zombie_lady_02" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\hair_zombie_lady_black_02.png" left="-23" right="27" top="-28" bottom="53" />
<sprite id="hair_grey_zombie_lady_01" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\hair_zombie_lady_grey_01.png" left="-28" right="28" top="-11" bottom="57" />
<sprite id="hair_grey_zombie_lady_02" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\hair_zombie_lady_grey_02.png" left="-23" right="27" top="-28" bottom="53" />
<sprite id="bust_vampire_head_lady_detail_01" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\bust_vampire_head_lady_detail_01.png" left="-14" right="24" top="12" bottom="48" />
<sprite id="bust_vampire_lady_detail_01" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\bust_vampire_lady_detail_01.png" left="-51" right="29" top="-46" bottom="14" />
<sprite id="bust_vampire_lady_detail_02" offsetY="35" ic="FF5B6878" width="104" height="142" img="entity\undead\bust_vampire_lady_detail_02.png" left="-34" right="31" top="-45" bottom="-4" />

<sprite id="bust_demon_hound_01" offsetY="35" ic="FF192432" img="entity\undead\bust_demon_hound_01.png" left="-65" right="65" top="-53" bottom="52" />
<sprite id="bust_demon_hound_02" offsetY="35" ic="FF192432" img="entity\undead\bust_demon_hound_02.png" left="-65" right="65" top="-53" bottom="52" />
<sprite id="bust_demon_hound_spirit_01" offsetY="35" ic="FF192432" img="entity\undead\bust_demon_hound_spirit_01.png" left="-65" right="65" top="-53" bottom="52" />
<sprite id="bust_demon_hound_injury" offsetY="35" offsetX="-10" ic="FF192432" width="106" height="99" img="entity\undead\bust_demon_hound_injury.png" left="-55" right="51" top="-54" bottom="45" />
<sprite id="bust_demon_hound_dead" offsetY="12" f="64FF" ic="FF465E6A" img="entity\undead\bust_demon_hound_dead.png" left="-58" right="59" />
<sprite id="bust_demon_hound_head_dead" offsetY="35" ic="FF465E6A" img="entity\undead\bust_demon_hound_head_dead.png" left="-58" right="-2" top="-35" bottom="5" />
<sprite id="bust_demon_hound_essence" offsetY="0" offsetX="0" ic="FF192432" width="34" height="93" img="entity\undead\bust_demon_hound_essence.png" left="0" right="34" top="0" bottom="93" />

<sprite id="bear_01" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bear_01.png" left="-64" right="70" top="-67" bottom="83" />
<sprite id="bear_01_injured" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bear_01_injured.png" left="-64" right="70" top="-67" bottom="83" />
<sprite id="bear_head_01" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bear_head_01.png" left="-64" right="70" top="-67" bottom="83" />
<sprite id="bear_01_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bear_01_dead.png" left="-83" right="79" top="-70" bottom="62" />
<sprite id="bear_01_dead_bloodpool" offsetY="30" f="6420" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bear_01_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bear_01_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bear_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bear_01_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bear_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />
<sprite id="bear_head_01_dead" offsetY="30" f="64F6" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bear_head_01_dead.png" left="4" right="76" top="-62" bottom="8" />
<sprite id="bear_head_01_dead_bloodpool" offsetY="30" f="6420" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bear_head_01_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />

<sprite id="legend_catapult" offsetX="-5" offsetY="35" ic="FF555758" width="174" height="214" img="entity\catapult.png" left="-68" right="82" top="-81" bottom="90" />
<sprite id="legend_catapult_damaged" offsetX="-5" offsetY="35" ic="FF171844" width="174" height="214" img="entity\catapult_damaged.png" left="-68" right="82" top="-81" bottom="90" />
<sprite id="legend_catapult_dead" offsetY="30" f="64FF" ic="FF3F4149" width="169" height="139" img="entity\catapult_dead.png" left="-84" right="85" top="-70" bottom="62" />
<sprite id="legend_catapult_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\catapult_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="legend_catapult_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\catapult_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />

<sprite id="bust_schrat_body_01_injured" offsetX="-5" offsetY="35" ic="FF36586C" width="174" height="214" img="entity\beasts\bust_schrat_body_01_injured.png" left="-32" right="50" top="-47" bottom="23" />

<sprite id="bust_rat_head_01" offsetY="35" ic="FF353C40" width="104" height="142" img="entity\beasts\bust_rat_head_01.png" left="-43" right="35" top="-34" bottom="48" />
<sprite id="bust_rat_head_01_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343A" width="169" height="139" img="entity\beasts\bust_rat_head_02_dead.png" left="-5" right="75" top="-69" bottom="31" />
<sprite id="bust_rat_body_01" offsetY="35" ic="FF2A2D2F" width="104" height="142" img="entity\beasts\bust_rat_body_01.png" left="-38" right="46" top="-56" bottom="34" />
<sprite id="bust_rat_body_01_dead" offsetX="5" offsetY="20" f="64FF" ic="FF252930" width="169" height="139" img="entity\beasts\bust_rat_body_01_dead.png" left="-65" right="69" top="-54" bottom="52" />
<sprite id="bust_rat_01_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_rat_injured.png" left="-25" right="35" top="-44" bottom="14" />
<sprite id="bust_rat_head_02" offsetY="35" ic="FF353C40" width="104" height="142" img="entity\beasts\bust_rat_head_02.png" left="-43" right="35" top="-34" bottom="48" />
<sprite id="bust_rat_head_02_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343A" width="169" height="139" img="entity\beasts\bust_rat_head_02_dead.png" left="-5" right="75" top="-69" bottom="31" />
<sprite id="bust_rat_body_02" offsetY="35" ic="FF2A2D2F" width="104" height="142" img="entity\beasts\bust_rat_body_02.png" left="-38" right="46" top="-56" bottom="34" />
<sprite id="bust_rat_body_02_dead" offsetX="5" offsetY="20" f="64FF" ic="FF252930" width="169" height="139" img="entity\beasts\bust_rat_body_02_dead.png" left="-65" right="69" top="-54" bottom="52" />
<sprite id="bust_rat_02_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_rat_injured.png" left="-25" right="35" top="-44" bottom="14" />
<sprite id="bust_rat_head_03" offsetY="35" ic="FF353C40" width="104" height="142" img="entity\beasts\bust_rat_head_03.png" left="-43" right="35" top="-34" bottom="48" />
<sprite id="bust_rat_head_03_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343A" width="169" height="139" img="entity\beasts\bust_rat_head_03_dead.png" left="-5" right="75" top="-69" bottom="31" />
<sprite id="bust_rat_body_03" offsetY="35" ic="FF2A2D2F" width="104" height="142" img="entity\beasts\bust_rat_body_03.png" left="-38" right="46" top="-56" bottom="34" />
<sprite id="bust_rat_body_03_dead" offsetX="5" offsetY="20" f="64FF" ic="FF252930" width="169" height="139" img="entity\beasts\bust_rat_body_03_dead.png" left="-65" right="69" top="-54" bottom="52" />
<sprite id="bust_rat_03_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_rat_injured.png" left="-25" right="35" top="-44" bottom="14" />
<sprite id="bust_rat_head_04" offsetY="35" ic="FF353C40" width="104" height="142" img="entity\beasts\bust_rat_head_04.png" left="-43" right="35" top="-34" bottom="48" />
<sprite id="bust_rat_head_04_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343A" width="169" height="139" img="entity\beasts\bust_rat_head_04_dead.png" left="-5" right="75" top="-69" bottom="31" />
<sprite id="bust_rat_body_04" offsetY="35" ic="FF2A2D2F" width="104" height="142" img="entity\beasts\bust_rat_body_04.png" left="-38" right="46" top="-56" bottom="34" />
<sprite id="bust_rat_body_04_dead" offsetX="5" offsetY="20" f="64FF" ic="FF252930" width="169" height="139" img="entity\beasts\bust_rat_body_04_dead.png" left="-65" right="69" top="-54" bottom="52" />
<sprite id="bust_rat_04_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_rat_injured.png" left="-25" right="35" top="-44" bottom="14" />
<sprite id="bust_rat_head_05" offsetY="35" ic="FF353C40" width="104" height="142" img="entity\beasts\bust_rat_head_05.png" left="-43" right="35" top="-34" bottom="48" />
<sprite id="bust_rat_head_05_dead" offsetX="5" offsetY="20" f="64F6" f1="30" f2="-15" ic="FF2E343A" width="169" height="139" img="entity\beasts\bust_rat_head_05_dead.png" left="-5" right="75" top="-69" bottom="31" />
<sprite id="bust_rat_body_05" offsetY="35" ic="FF2A2D2F" width="104" height="142" img="entity\beasts\bust_rat_body_05.png" left="-38" right="46" top="-56" bottom="34" />
<sprite id="bust_rat_body_05_dead" offsetX="5" offsetY="20" f="64FF" ic="FF252930" width="169" height="139" img="entity\beasts\bust_rat_body_05_dead.png" left="-65" right="69" top="-54" bottom="52" />
<sprite id="bust_rat_05_injured" offsetY="35" ic="FF131231" width="104" height="142" img="entity\beasts\bust_rat_injured.png" left="-25" right="35" top="-44" bottom="14" />

<sprite id="bust_unhold_body_04_injured" offsetX="-5" offsetY="35" ic="FF181946" width="174" height="214" img="entity\beasts\bust_unhold_body_04_injured.png" left="-78" right="50" top="-48" bottom="62" />
<sprite id="bust_unhold_body_04" offsetX="-5" offsetY="35" ic="FF272C3A" width="174" height="214" img="entity\beasts\bust_unhold_body_04.png" left="-64" right="70" top="-67" bottom="83" />
<sprite id="bust_unhold_body_04_dead" offsetY="30" f="64FF" ic="FF23283B" width="169" height="139" img="entity\beasts\bust_unhold_body_04_dead.png" left="-83" right="79" top="-70" bottom="62" />
<sprite id="bust_unhold_head_04" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_head_04.png" left="-69" right="21" top="-24" bottom="68" />
<sprite id="bust_unhold_head_04_dead" offsetY="30" f="64F6" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_head_04_dead.png" left="4" right="76" top="-62" bottom="8" />
<sprite id="bust_unhold_head_04_dead_bloodpool" offsetY="30" f="6420" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_head_04_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_body_04_dead_arrows" offsetY="30" f="64FB" ic="FF444B4F" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_arrows.png" left="-19" right="53" top="-19" bottom="37" />
<sprite id="bust_unhold_body_04_dead_javelin" offsetY="30" f="64FB" ic="FF141B29" width="169" height="139" img="entity\beasts\bust_unhold_rock_body_01_dead_javelin.png" left="-14" right="78" top="-2" bottom="54" />
<sprite id="bust_unhold_head_05" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF39455B" width="174" height="214" img="entity\beasts\bust_unhold_head_05.png" left="-69" right="21" top="-24" bottom="68" />
<sprite id="bust_unhold_head_05_dead" offsetY="30" f="64F6" f1="40" f2="-20" ic="FF343E56" width="169" height="139" img="entity\beasts\bust_unhold_head_05_dead.png" left="4" right="76" top="-62" bottom="8" />
<sprite id="bust_unhold_head_05_dead_bloodpool" offsetY="30" f="6420" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_head_04_dead_bloodpool.png" left="-9" right="85" top="-64" bottom="16" />
<sprite id="bust_unhold_head_06" offsetX="-5" offsetY="35" f1="-30" f2="10" ic="FF636C75" width="174" height="214" img="entity\beasts\bust_unhold_head_06.png" left="-68" right="26" top="-43" bottom="81" />
<sprite id="bust_unhold_head_06_dead" offsetY="30" f1="40" f2="-20" ic="FF5B636F" width="169" height="139" img="entity\beasts\bust_unhold_head_06_dead.png" left="-17" right="85" top="-70" bottom="14" />
<sprite id="bust_unhold_head_06_dead_bloodpool" offsetY="30" f="6420" f1="40" f2="-20" width="169" height="139" img="entity\beasts\bust_unhold_head_04_dead_bloodpool.png" left="-20" right="82" top="-62" bottom="16" />

<sprite id="bust_skeleton_body_01_injured" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\bust_skeleton_body_injured.png" left="-37" right="33" top="-45" bottom="3" />
<sprite id="bust_skeleton_body_02_injured" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\bust_skeleton_body_injured.png" left="-37" right="33" top="-45" bottom="3" />

<sprite id="bust_dawg_01_armor_01" offsetY="25" ic="FF212748" width="104" height="142" img="entity\beasts\bust_dawg_01_armor_01.png" left="-34" right="30" top="-37" bottom="21" />
<sprite id="bust_dawg_01_armor_01_damaged" offsetY="25" ic="FF202645" width="104" height="142" img="entity\beasts\bust_dawg_01_armor_01_damaged.png" left="-34" right="30" top="-37" bottom="21" />
<sprite id="bust_dawg_01_armor_01_dead" offsetY="4" f="64FF" ic="FF222849" width="117" height="64" img="entity\beasts\bust_dawg_01_armor_01_dead.png" left="-14" right="58" top="-29" bottom="33" />
<sprite id="bust_dawg_01_body_01_dead_arrows" offsetY="8" f="64FA" ic="FF434A4F" width="117" height="64" img="entity\beasts\bust_dog_01_body_dead_arrows.png" left="26" right="58" />
<sprite id="bust_dawg_01_body_01_dead_javelin" offsetY="8" f="64FA" ic="FF151C29" width="117" height="130" img="entity\beasts\bust_dog_01_body_dead_javelin.png" left="-6" right="54" top="-21" bottom="63" />
<sprite id="bust_dawg_01_head_01_dead_bloodpool" offsetY="8" f="6420" f1="-10" f2="-15" width="117" height="64" img="entity\beasts\bust_dawg_01_head_dead_bloodpool.png" left="-32" right="28" top="-32" bottom="12" />
<sprite id="bust_dawg_01_injured" offsetY="25" ic="FF111134" width="104" height="142" img="entity\beasts\bust_dawg_01_injured.png" left="-22" right="30" top="-23" bottom="35" />
<sprite id="bust_dawg_01_body_01" offsetY="25" ic="FF242B3A" width="104" height="142" img="entity\beasts\bust_dawg_01_body_01.png" left="-34" right="42" top="-37" bottom="21" />
<sprite id="bust_dawg_01_body_01_dead" offsetY="8" ic="FF22293E" img="entity\beasts\bust_dawg_01_body_01_dead.png" left="-58" right="59" />
<sprite id="bust_dawg_01_body_02_dead" offsetY="8" ic="FF262530" img="entity\beasts\bust_dawg_01_body_02_dead.png" left="-58" right="59" />
<sprite id="bust_dawg_01_body_02_dead_arrows" offsetY="8" f="64FA" ic="FF434A4F" width="117" height="64" img="entity\beasts\bust_dog_01_body_dead_arrows.png" left="26" right="58" />
<sprite id="bust_dawg_01_body_02_dead_javelin" offsetY="8" f="64FA" ic="FF151C29" width="117" height="130" img="entity\beasts\bust_dog_01_body_dead_javelin.png" left="-6" right="54" top="-21" bottom="63" />
<sprite id="bust_dawg_01_head_01" offsetY="25" ic="FF2B3144" width="104" height="142" img="entity\beasts\bust_dawg_01_head_01.png" left="-3" right="57" top="-2" bottom="46" />
<sprite id="bust_dawg_01_head_01_dead" offsetY="8" f="64FE" f1="-10" f2="-15" ic="FF272C3F" width="117" height="64" img="entity\beasts\bust_dawg_01_head_01_dead.png" left="-37" right="19" top="-32" bottom="8" />
<sprite id="bust_dawg_01_head_02_dead" offsetY="8" f="64FE" f1="-10" f2="-15" ic="FF2C2931" width="117" height="64" img="entity\beasts\bust_dawg_01_head_02_dead.png" left="-36" right="20" top="-32" bottom="8" />
<sprite id="bust_dawg_01_head_02_dead_bloodpool" offsetY="8" f="6420" f1="-10" f2="-15" width="117" height="64" img="entity\beasts\bust_dawg_01_head_dead_bloodpool.png" left="-32" right="28" top="-32" bottom="12" />
<sprite id="bust_dawg_01_body_02" offsetY="25" ic="FF2A2627" width="104" height="142" img="entity\beasts\bust_dawg_01_body_02.png" left="-34" right="42" top="-37" bottom="21" />
<sprite id="bust_dawg_01_head_02" offsetY="25" ic="FF312F35" width="104" height="142" img="entity\beasts\bust_dawg_01_head_02.png" left="-3" right="57" top="-4" bottom="44" />
<sprite id="bust_dawg_01_body_01_eyes_closed" offsetY="25" width="104" height="142" img="entity\beasts\bust_dawg_01_body_01_eyes_closed.png" left="23" right="33" top="28" bottom="34" />
<sprite id="bust_dawg_01_body_02_eyes_closed" offsetY="25" width="104" height="142" img="entity\beasts\bust_dawg_01_body_02_eyes_closed.png" left="23" right="33" top="28" bottom="34" />

<sprite id="bust_hyena_07" offsetX="-10" offsetY="35" ic="FF1F334E" width="104" height="142" img="entity\beasts\bust_hyena_07.png" left="-52" right="50" top="-54" bottom="20" />
<sprite id="bust_hyena_07_body_dead" offsetX="4" offsetY="24" f="6403" ic="FF1B2944" width="179" height="154" img="entity\beasts\bust_hyena_07_body_dead.png" left="-85" right="81" />
<sprite id="bust_hyena_07_head" offsetX="-10" offsetY="35" ic="FF273D55" width="104" height="142" img="entity\beasts\bust_hyena_07_head.png" left="-49" right="9" top="-41" bottom="35" />
<sprite id="bust_hyena_07_head_dead" offsetX="4" offsetY="24" f="6401" ic="FF263953" width="179" height="154" img="entity\beasts\bust_hyena_07_head_dead.png" left="-47" right="25" top="-48" bottom="18" />
<sprite id="bust_hyena_08" offsetX="-10" offsetY="35" ic="FF1F334E" width="104" height="142" img="entity\beasts\bust_hyena_08.png" top="-58" bottom="30" />
<sprite id="bust_hyena_08_head" offsetX="-10" offsetY="35" ic="FF2A4059" width="104" height="142" img="entity\beasts\bust_hyena_08_head.png" left="-50" right="10" top="-34" bottom="36" />
<sprite id="bust_hyena_08_head_dead" offsetX="4" offsetY="24" f="6401" ic="FF283B55" width="179" height="154" img="entity\beasts\bust_hyena_08_head_dead.png" left="-48" right="22" top="-52" bottom="12" />

<sprite id="bust_ghost_body_01" offsetY="35" ic="FF364656" width="104" height="142" img="entity\undead\bust_ghost_body_01.png" left="-39" right="43" top="-61" bottom="13" />
<sprite id="bust_ghost_head_01" offsetY="35" ic="FF5877A6" width="104" height="142" img="entity\undead\bust_ghost_head_01.png" left="-20" right="30" top="-21" bottom="47" />

<sprite id="bust_greater_flesh_golem_armor_04" offsetY="35" ic="FF333749" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_04.png" left="-64" right="66" top="-59" bottom="47" />
<sprite id="bust_greater_flesh_golem_armor_04_damaged" offsetY="35" ic="FF333648" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_04_damaged.png" left="-64" right="66" top="-60" bottom="48" />
<sprite id="bust_greater_flesh_golem_armor_04_dead" offsetY="30" f="6402" ic="FF343649" width="225" height="215" img="entity\undead\bust_greater_flesh_golem_armor_04_dead.png" left="-74" right="62" top="-70" bottom="50" />
<sprite id="bust_greater_flesh_golem_armor_02_02" offsetY="35" ic="FF333749" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_02_02.png" left="-64" right="66" top="-59" bottom="47" />
<sprite id="bust_greater_flesh_golem_armor_02_02_damaged" offsetY="35" ic="FF333648" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_02_02_damaged.png" left="-64" right="66" top="-60" bottom="48" />
<sprite id="bust_greater_flesh_golem_armor_02_02_dead" offsetY="30" f="6402" ic="FF343649" width="225" height="215" img="entity\undead\bust_greater_flesh_golem_armor_02_02_dead.png" left="-74" right="62" top="-70" bottom="50" />
<sprite id="bust_greater_flesh_golem_armor_04_01" offsetY="35" ic="FF333749" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_04_01.png" left="-64" right="66" top="-59" bottom="47" />
<sprite id="bust_greater_flesh_golem_armor_04_01_damaged" offsetY="35" ic="FF333648" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_04_01_damaged.png" left="-64" right="66" top="-60" bottom="48" />
<sprite id="bust_greater_flesh_golem_armor_04_01_dead" offsetY="30" f="6402" ic="FF343649" width="225" height="215" img="entity\undead\bust_greater_flesh_golem_armor_04_01_dead.png" left="-74" right="62" top="-70" bottom="50" />
<sprite id="bust_greater_flesh_golem_armor_04_02" offsetY="35" ic="FF333749" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_04_02.png" left="-64" right="66" top="-59" bottom="47" />
<sprite id="bust_greater_flesh_golem_armor_04_02_damaged" offsetY="35" ic="FF333648" width="174" height="214" img="entity\undead\bust_greater_flesh_golem_armor_04_02_damaged.png" left="-64" right="66" top="-60" bottom="48" />
<sprite id="bust_greater_flesh_golem_armor_04_02_dead" offsetY="30" f="6402" ic="FF343649" width="225" height="215" img="entity\undead\bust_greater_flesh_golem_armor_04_02_dead.png" left="-74" right="62" top="-70" bottom="50" />

<sprite id="bust_mummy_body_01" offsetY="35" ic="FF313E48" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_01.png" left="-40" right="52" top="-51" bottom="23" />
<sprite id="bust_mummy_body_02" offsetY="35" ic="FF344252" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_02.png" left="-36" right="44" top="-48" bottom="20" />
<sprite id="bust_mummy_body_02_injured" offsetY="35" ic="FF404F62" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_02_injured.png" left="-33" right="44" top="-46" bottom="20" />
<sprite id="bust_mummy_body_bandage_01" offsetY="35" ic="FF354551" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_01.png" left="-37" right="43" top="-48" bottom="9" />
<sprite id="bust_mummy_body_bandage_01_damaged" offsetY="35" ic="FF344550" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_01_damaged.png" left="-37" right="43" top="-48" bottom="9" />
<sprite id="bust_mummy_body_bandage_02" offsetY="35" ic="FF364853" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_02.png" left="-33" right="36" top="-36" bottom="9" />
<sprite id="bust_mummy_body_bandage_02_damaged" offsetY="35" ic="FF364854" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_02_damaged.png" left="-33" right="36" top="-36" bottom="9" />
<sprite id="bust_mummy_body_bandage_03" offsetY="35" ic="FF34444F" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_03.png" left="-37" right="43" top="-48" bottom="9" />
<sprite id="bust_mummy_body_bandage_03_damaged" offsetY="35" ic="FF354550" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_03_damaged.png" left="-37" right="43" top="-48" bottom="9" />
<sprite id="bust_mummy_head_01" offsetY="35" ic="FF4E5053" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_01.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_02" offsetY="35" ic="FF4E5053" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_02.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_03" offsetY="35" ic="FF4E5053" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_03.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_04" offsetY="35" ic="FF4E5053" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_04.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_05" offsetY="35" ic="FF374352" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_05.png" left="-15" right="30" top="-10" bottom="47" />
<sprite id="bust_mummy_head_06" offsetY="35" ic="FF34404F" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_06.png" left="-15" right="30" top="-10" bottom="47" />
<sprite id="bust_mummy_head_07" offsetY="35" ic="FF353F4E" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_07.png" left="-15" right="30" top="-7" bottom="47" />
<sprite id="bust_mummy_head_injured" offsetY="35" ic="FF344351" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_injured.png" left="-9" right="20" top="3" bottom="43" />
<sprite id="bust_mummy_head_bandage_01" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_01_damaged" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_damaged.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_01_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_02" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_02.png" left="-28" right="42" top="-22" bottom="48" />
<sprite id="bust_mummy_head_bandage_02_damaged" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_02_damaged.png" left="-28" right="42" top="-22" bottom="48" />
<sprite id="bust_mummy_head_bandage_02_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_03" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_03.png" left="-31" right="39" top="-11" bottom="59" />
<sprite id="bust_mummy_head_bandage_03_damaged" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_03_damaged.png" left="-31" right="39" top="-11" bottom="59" />
<sprite id="bust_mummy_head_bandage_03_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_04" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_04.png" left="-32" right="38" top="-11" bottom="59" />
<sprite id="bust_mummy_head_bandage_04_damaged" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_04_damaged.png" left="-32" right="38" top="-11" bottom="59" />
<sprite id="bust_mummy_head_bandage_04_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_05" offsetY="35" ic="FF31414C" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_05.png" left="-17" right="28" top="-21" bottom="50" />
<sprite id="bust_mummy_head_bandage_05_damaged" offsetY="35" ic="FF30404B" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_05_damaged.png" left="-17" right="28" top="-21" bottom="50" />
<sprite id="bust_mummy_head_bandage_05_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_06" offsetY="35" ic="FF33414D" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_06.png" left="-17" right="27" top="6" bottom="31" />
<sprite id="bust_mummy_head_bandage_06_damaged" offsetY="35" ic="FF33414D" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_06_damaged.png" left="-17" right="27" top="6" bottom="31" />
<sprite id="bust_mummy_head_bandage_06_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_head_bandage_07" offsetY="35" ic="FF32404C" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_07.png" left="-11" right="23" top="-10" bottom="15" />
<sprite id="bust_mummy_head_bandage_07_damaged" offsetY="35" ic="FF32414C" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_07_damaged.png" left="-11" right="23" top="-10" bottom="15" />
<sprite id="bust_mummy_head_bandage_07_dead" offsetY="35" ic="FF3C6073" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_01_dead.png" left="-17" right="29" top="-14" bottom="48" />
<sprite id="bust_mummy_body_01_dead" offsetY="12" f="64FF" ic="FF465E6A" img="entity\undead\mummies\bust_mummy_body_01_dead.png" left="-58" right="59" />
<sprite id="bust_mummy_body_02_dead" offsetY="12" f="64FF" ic="FF445861" img="entity\undead\mummies\bust_mummy_body_02_dead.png" left="-58" right="59" />
<sprite id="bust_mummy_head_01_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF313D49" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_01_dead.png" left="-45" right="11" top="-53" bottom="3" />
<sprite id="bust_mummy_head_02_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF313D49" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_02_dead.png" left="-45" right="11" top="-53" bottom="3" />
<sprite id="bust_mummy_head_03_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF313D49" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_03_dead.png" left="-45" right="11" top="-53" bottom="3" />
<sprite id="bust_mummy_head_04_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF313D49" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_04_dead.png" left="-45" right="11" top="-53" bottom="3" />
<sprite id="bust_mummy_head_05_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF35414E" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_05_dead.png" left="-44" right="10" top="-53" bottom="4" />
<sprite id="bust_mummy_head_06_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF35414E" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_05_dead.png" left="-44" right="10" top="-53" bottom="4" />
<sprite id="bust_mummy_head_07_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF46606C" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_07_dead.png" left="-56" right="22" top="-64" bottom="15" />

<sprite id="bust_mummy_body_bird_01" offsetY="35" ic="FF374656" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_bird_01.png" left="-39" right="48" top="-48" bottom="26" />
<sprite id="bust_mummy_body_bird_01_injured" offsetY="35" ic="FF3E4C5E" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_bird_01_injured.png" left="-37" right="48" top="-45" bottom="26" />
<sprite id="bust_mummy_armor_bird_01_01" offsetY="35" ic="FF263B4A" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_bird_01_01.png" left="-39" right="47" top="-47" bottom="17" />
<sprite id="bust_mummy_armor_bird_01_01_damaged" offsetY="35" ic="FF233643" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_bird_01_01_damaged.png" left="-39" right="47" top="-47" bottom="17" />
<sprite id="bust_mummy_armor_bird_02_01" offsetY="35" ic="FF283844" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_bird_02_01.png" left="-42" right="51" top="-40" bottom="17" />
<sprite id="bust_mummy_armor_bird_02_01_damaged" offsetY="35" ic="FF263641" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_bird_02_01_damaged.png" left="-42" right="51" top="-40" bottom="17" />
<sprite id="bust_mummy_armor_bird_02_02" offsetY="35" ic="FF213A4D" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_bird_02_02.png" left="-42" right="51" top="-40" bottom="17" />
<sprite id="bust_mummy_armor_bird_02_02_damaged" offsetY="35" ic="FF203849" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_bird_02_02_damaged.png" left="-42" right="51" top="-40" bottom="17" />
<sprite id="bust_mummy_body_bandage_bird_01" offsetY="35" ic="FF344550" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_bird_01.png" left="-39" right="47" top="-47" bottom="14" />
<sprite id="bust_mummy_body_bandage_bird_01_damaged" offsetY="35" ic="FF344450" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_bird_01_damaged.png" left="-39" right="47" top="-47" bottom="14" />
<sprite id="bust_mummy_body_bandage_bird_02" offsetY="35" ic="FF364752" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_bird_02.png" left="-35" right="40" top="-34" bottom="14" />
<sprite id="bust_mummy_body_bandage_bird_02_damaged" offsetY="35" ic="FF364853" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_bird_02_damaged.png" left="-35" right="40" top="-34" bottom="14" />
<sprite id="bust_mummy_body_bandage_bird_03" offsetY="35" ic="FF34444E" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_bird_03.png" left="-39" right="47" top="-47" bottom="14" />
<sprite id="bust_mummy_body_bandage_bird_03_damaged" offsetY="35" ic="FF344550" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_bird_03_damaged.png" left="-39" right="47" top="-47" bottom="14" />
<sprite id="bust_mummy_head_bird_01" offsetY="35" ic="FF405263" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_bird_01.png" left="-20" right="50" top="-7" bottom="49" />
<sprite id="bust_mummy_head_bird_02" offsetY="35" ic="FF3F5464" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_bird_02.png" left="-20" right="42" top="-7" bottom="48" />
<sprite id="bust_mummy_head_bird_03" offsetY="35" ic="FF3D5160" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_bird_03.png" left="-21" right="42" top="-10" bottom="48" />
<sprite id="bust_mummy_head_bird_injured" offsetY="35" ic="FF1B2832" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_bird_injured.png" left="10" right="37" top="6" bottom="38" />
<sprite id="bust_mummy_eye_bird_deco" offsetY="35" ic="FF143046" width="104" height="142" img="entity\undead\mummies\bust_mummy_eye_bird_deco.png" left="1" right="14" top="21" bottom="33" />
<sprite id="bust_mummy_eye_bird_glow" offsetY="35" ic="FFC9B897" width="104" height="142" img="entity\undead\mummies\bust_mummy_eye_bird_glow.png" left="-1" right="37" top="26" bottom="39" />
<sprite id="bust_mummy_head_bandage_bird_01" offsetY="35" ic="FF374652" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_bird_01.png" left="10" right="43" top="-7" bottom="29" />
<sprite id="bust_mummy_head_bandage_bird_01_damaged" offsetY="35" ic="FF374651" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_bird_01_damaged.png" left="10" right="43" top="-7" bottom="29" />
<sprite id="bust_mummy_head_bandage_bird_02" offsetY="35" ic="FF374652" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_bird_02.png" left="-11" right="39" top="8" bottom="48" />
<sprite id="bust_mummy_head_bandage_bird_02_damaged" offsetY="35" ic="FF384752" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_bird_02_damaged.png" left="-11" right="39" top="8" bottom="48" />
<sprite id="bust_mummy_head_bandage_bird_03" offsetY="35" ic="FF35454F" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_bird_03.png" left="-13" right="36" top="6" bottom="50" />
<sprite id="bust_mummy_head_bandage_bird_03_damaged" offsetY="35" ic="FF34434D" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_bird_03_damaged.png" left="-13" right="36" top="6" bottom="50" />
<sprite id="bust_mummy_helmet_bird_01_01" offsetY="35" ic="FF264056" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_01_01.png" left="-27" right="41" top="-9" bottom="58" />
<sprite id="bust_mummy_helmet_bird_01_01_damaged" offsetY="35" ic="FF253D52" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_01_01_damaged.png" left="-27" right="41" top="-9" bottom="58" />
<sprite id="bust_mummy_helmet_bird_01_02" offsetY="35" ic="FF2B3D4C" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_01_02.png" left="-27" right="41" top="-9" bottom="58" />
<sprite id="bust_mummy_helmet_bird_01_02_damaged" offsetY="35" ic="FF2A3B4A" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_01_02_damaged.png" left="-27" right="41" top="-9" bottom="58" />
<sprite id="bust_mummy_helmet_bird_02_01" offsetY="35" ic="FF2E2E25" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_01.png" left="-25" right="41" top="-25" bottom="54" />
<sprite id="bust_mummy_helmet_bird_02_01_damaged" offsetY="35" ic="FF292B22" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_01_damaged.png" left="-25" right="41" top="-25" bottom="54" />
<sprite id="bust_mummy_helmet_bird_02_02" offsetY="35" ic="FF2A3438" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_02.png" left="-25" right="41" top="-25" bottom="54" />
<sprite id="bust_mummy_helmet_bird_02_02_damaged" offsetY="35" ic="FF253136" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_02_damaged.png" left="-25" right="41" top="-25" bottom="54" />
<sprite id="bust_mummy_helmet_bird_02_03" offsetY="35" ic="FF253741" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_03.png" left="-25" right="41" top="-25" bottom="54" />
<sprite id="bust_mummy_helmet_bird_02_03_damaged" offsetY="35" ic="FF21333D" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_03_damaged.png" left="-25" right="41" top="-25" bottom="54" />
<sprite id="bust_mummy_helmet_bird_02_04" offsetY="35" ic="FF263741" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_04.png" left="-25" right="41" top="-25" bottom="59" />
<sprite id="bust_mummy_helmet_bird_02_04_damaged" offsetY="35" ic="FF23333D" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_bird_02_04_damaged.png" left="-25" right="41" top="-25" bottom="59" />
<sprite id="bust_mummy_head_bird_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF3E525C" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_bird_dead.png" left="-59" right="26" top="-61" bottom="12" />

<sprite id="bust_mummy_body_croc_01" offsetY="35" ic="FF374656" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_croc_01.png" left="-44" right="51" top="-48" bottom="32" />
<sprite id="bust_mummy_body_croc_01_injured" offsetY="35" ic="FF3E4C5E" width="104" height="142" img="entity\undead\mummies\bust_mummy_body_croc_01_injured.png" left="-42" right="51" top="-46" bottom="32" />
<sprite id="bust_mummy_armor_croc_01_01" offsetY="35" ic="FF1A3446" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_01_01.png" left="-44" right="49" top="-47" bottom="20" />
<sprite id="bust_mummy_armor_croc_01_01_damaged" offsetY="35" ic="FF193344" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_01_01_damaged.png" left="-44" right="49" top="-47" bottom="20" />
<sprite id="bust_mummy_armor_croc_02_01" offsetY="35" ic="FF1C394B" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_02_01.png" left="-41" right="49" top="-38" bottom="25" />
<sprite id="bust_mummy_armor_croc_02_01_damaged" offsetY="35" ic="FF1B3748" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_02_01_damaged.png" left="-41" right="49" top="-38" bottom="25" />
<sprite id="bust_mummy_armor_croc_02_02" offsetY="35" ic="FF1F3844" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_02_02.png" left="-41" right="49" top="-38" bottom="25" />
<sprite id="bust_mummy_armor_croc_02_02_damaged" offsetY="35" ic="FF1E3642" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_02_02_damaged.png" left="-41" right="49" top="-38" bottom="25" />
<sprite id="bust_mummy_armor_croc_03_01" offsetY="35" ic="FF1D3949" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_03_01.png" left="-19" right="29" top="-9" bottom="33" />
<sprite id="bust_mummy_armor_croc_03_01_damaged" offsetY="35" ic="FF1D3847" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_03_01_damaged.png" left="-19" right="29" top="-9" bottom="33" />
<sprite id="bust_mummy_armor_croc_04_01" offsetY="35" ic="FF274862" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_04_01.png" left="-47" right="-6" top="-39" bottom="14" />
<sprite id="bust_mummy_armor_croc_04_01_damaged" offsetY="35" ic="FF27465E" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_04_01_damaged.png" left="-47" right="-6" top="-39" bottom="14" />
<sprite id="bust_mummy_armor_croc_04_02" offsetY="35" ic="FF2A465A" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_04_02.png" left="-47" right="-6" top="-39" bottom="14" />
<sprite id="bust_mummy_armor_croc_04_02_damaged" offsetY="35" ic="FF294457" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_armor_croc_04_02_damaged.png" left="-47" right="-6" top="-39" bottom="14" />
<sprite id="bust_mummy_body_bandage_croc_01" offsetY="35" ic="FF344550" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_croc_01.png" left="-44" right="50" top="-48" bottom="20" />
<sprite id="bust_mummy_body_bandage_croc_01_damaged" offsetY="35" ic="FF344450" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_croc_01_damaged.png" left="-44" right="50" top="-48" bottom="20" />
<sprite id="bust_mummy_body_bandage_croc_02" offsetY="35" ic="FF364753" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_croc_02.png" left="-40" right="42" top="-34" bottom="20" />
<sprite id="bust_mummy_body_bandage_croc_02_damaged" offsetY="35" ic="FF364853" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_croc_02_damaged.png" left="-40" right="42" top="-34" bottom="20" />
<sprite id="bust_mummy_body_bandage_croc_03" offsetY="35" ic="FF34444F" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_croc_03.png" left="-44" right="50" top="-48" bottom="20" />
<sprite id="bust_mummy_body_bandage_croc_03_damaged" offsetY="35" ic="FF344550" width="104" height="142" img="entity\undead\mummies\armor\bust_mummy_body_bandage_croc_03_damaged.png" left="-44" right="50" top="-48" bottom="20" />
<sprite id="bust_mummy_head_croc_01" offsetY="35" ic="FF455F70" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_croc_01.png" left="-45" right="54" top="5" bottom="62" />
<sprite id="bust_mummy_head_croc_02" offsetY="35" ic="FF405C6C" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_croc_02.png" left="-45" right="54" top="-16" bottom="61" />
<sprite id="bust_mummy_head_croc_03" offsetY="35" ic="FF486678" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_croc_03.png" left="-45" right="54" top="4" bottom="60" />
<sprite id="bust_mummy_head_croc_injured" offsetY="35" ic="FF112330" width="104" height="142" img="entity\undead\mummies\bust_mummy_head_croc_injured.png" left="-5" right="40" top="22" bottom="43" />
<sprite id="bust_mummy_eye_croc_glow" offsetY="35" ic="FFC9B897" width="104" height="142" img="entity\undead\mummies\bust_mummy_eye_croc_glow.png" left="1" right="36" top="33" bottom="45" />
<sprite id="bust_mummy_head_bandage_croc_01" offsetY="35" ic="FF394954" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_croc_01.png" left="9" right="46" top="3" bottom="38" />
<sprite id="bust_mummy_head_bandage_croc_01_damaged" offsetY="35" ic="FF394954" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_croc_01_damaged.png" left="9" right="46" top="3" bottom="38" />
<sprite id="bust_mummy_head_bandage_croc_02" offsetY="35" ic="FF354550" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_croc_02.png" left="-10" right="36" top="24" bottom="51" />
<sprite id="bust_mummy_head_bandage_croc_02_damaged" offsetY="35" ic="FF364651" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_croc_02_damaged.png" left="-10" right="36" top="24" bottom="51" />
<sprite id="bust_mummy_head_bandage_croc_03" offsetY="35" ic="FF33424B" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_croc_03.png" left="-15" right="35" top="7" bottom="56" />
<sprite id="bust_mummy_head_bandage_croc_03_damaged" offsetY="35" ic="FF313F49" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_croc_03_damaged.png" left="-15" right="35" top="7" bottom="56" />
<sprite id="bust_mummy_helmet_croc_01_01" offsetY="35" ic="FF183240" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_01_01.png" left="-13" right="43" top="-5" bottom="56" />
<sprite id="bust_mummy_helmet_croc_01_01_damaged" offsetY="35" ic="FF162F3B" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_01_01_damaged.png" left="-13" right="43" top="-5" bottom="56" />
<sprite id="bust_mummy_helmet_croc_02_01" offsetY="35" ic="FF214153" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_01.png" left="-20" right="43" top="-5" bottom="64" />
<sprite id="bust_mummy_helmet_croc_02_01_damaged" offsetY="35" ic="FF1E3C4D" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_01_damaged.png" left="-20" right="43" top="-5" bottom="64" />
<sprite id="bust_mummy_helmet_croc_02_02" offsetY="35" ic="FF284246" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_02.png" left="-20" right="43" top="-5" bottom="64" />
<sprite id="bust_mummy_helmet_croc_02_02_damaged" offsetY="35" ic="FF263F43" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_02_damaged.png" left="-20" right="43" top="-5" bottom="64" />
<sprite id="bust_mummy_helmet_croc_02_03" offsetY="35" ic="FF243D47" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_03.png" left="-20" right="43" top="-5" bottom="64" />
<sprite id="bust_mummy_helmet_croc_02_03_damaged" offsetY="35" ic="FF223A44" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_03_damaged.png" left="-20" right="43" top="-5" bottom="64" />
<sprite id="bust_mummy_helmet_croc_02_04" offsetY="35" ic="FF204153" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_04.png" left="-13" right="43" top="-5" bottom="61" />
<sprite id="bust_mummy_helmet_croc_02_04_damaged" offsetY="35" ic="FF1F3E4F" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_04_damaged.png" left="-13" right="43" top="-5" bottom="61" />
<sprite id="bust_mummy_helmet_croc_02_05" offsetY="35" ic="FF263F4A" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_05.png" left="-13" right="43" top="-5" bottom="61" />
<sprite id="bust_mummy_helmet_croc_02_05_damaged" offsetY="35" ic="FF253E47" width="104" height="142" img="entity\undead\mummies\helmets\bust_mummy_helmet_croc_02_05_damaged.png" left="-13" right="43" top="-5" bottom="61" />
<sprite id="bust_mummy_head_croc_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF48636F" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_croc_dead.png" left="-58" right="23" top="-66" bottom="16" />

<sprite id="bust_mummy_body_dog_01" offsetY="35" ic="FF374656" width="174" height="214" img="entity\undead\mummies\bust_mummy_body_dog_01.png" left="-39" right="47" top="-48" bottom="24" />
<sprite id="bust_mummy_body_dog_01_injured" offsetY="35" ic="FF3E4C5E" width="174" height="214" img="entity\undead\mummies\bust_mummy_body_dog_01_injured.png" left="-37" right="47" top="-46" bottom="24" />
<sprite id="bust_mummy_armor_dog_01_01" offsetY="35" ic="FF172631" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_01_01.png" left="-41" right="47" top="-45" bottom="18" />
<sprite id="bust_mummy_armor_dog_01_01_damaged" offsetY="35" ic="FF172530" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_01_01_damaged.png" left="-41" right="47" top="-45" bottom="18" />
<sprite id="bust_mummy_armor_dog_01_02" offsetY="35" ic="FF182833" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_01_02.png" left="-41" right="46" top="-45" bottom="17" />
<sprite id="bust_mummy_armor_dog_01_02_damaged" offsetY="35" ic="FF172731" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_01_02_damaged.png" left="-41" right="46" top="-45" bottom="17" />
<sprite id="bust_mummy_armor_dog_02_01" offsetY="35" ic="FF203B4E" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_02_01.png" left="-37" right="46" top="-41" bottom="16" />
<sprite id="bust_mummy_armor_dog_02_01_damaged" offsetY="35" ic="FF1F394B" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_02_01_damaged.png" left="-37" right="46" top="-41" bottom="16" />
<sprite id="bust_mummy_armor_dog_02_02" offsetY="35" ic="FF203C4F" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_02_02.png" left="-37" right="46" top="-41" bottom="16" />
<sprite id="bust_mummy_armor_dog_02_02_damaged" offsetY="35" ic="FF1F3A4C" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_02_02_damaged.png" left="-37" right="46" top="-41" bottom="16" />
<sprite id="bust_mummy_armor_dog_03_01" offsetY="35" ic="FF1F3D4E" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_03_01.png" left="-6" right="30" top="-11" bottom="21" />
<sprite id="bust_mummy_armor_dog_03_01_damaged" offsetY="35" ic="FF1D3847" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_dog_03_01_damaged.png" left="-6" right="30" top="-11" bottom="21" />
<sprite id="bust_mummy_body_bandage_dog_01" offsetY="35" ic="FF344550" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_dog_01.png" left="-39" right="47" top="-48" bottom="13" />
<sprite id="bust_mummy_body_bandage_dog_01_damaged" offsetY="35" ic="FF344450" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_dog_01_damaged.png" left="-39" right="47" top="-48" bottom="13" />
<sprite id="bust_mummy_body_bandage_dog_02" offsetY="35" ic="FF354752" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_dog_02.png" left="-35" right="40" top="-35" bottom="13" />
<sprite id="bust_mummy_body_bandage_dog_02_damaged" offsetY="35" ic="FF364853" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_dog_02_damaged.png" left="-35" right="40" top="-35" bottom="13" />
<sprite id="bust_mummy_body_bandage_dog_03" offsetY="35" ic="FF34444E" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_dog_03.png" left="-39" right="47" top="-48" bottom="13" />
<sprite id="bust_mummy_body_bandage_dog_03_damaged" offsetY="35" ic="FF344550" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_dog_03_damaged.png" left="-39" right="47" top="-48" bottom="13" />
<sprite id="bust_mummy_head_dog_01" offsetY="35" ic="FF466070" width="174" height="214" img="entity\undead\mummies\bust_mummy_head_dog_01.png" left="-14" right="35" top="-11" bottom="55" />
<sprite id="bust_mummy_head_dog_02" offsetY="35" ic="FF455F70" width="174" height="214" img="entity\undead\mummies\bust_mummy_head_dog_02.png" left="-14" right="35" top="-11" bottom="55" />
<sprite id="bust_mummy_head_dog_03" offsetY="35" ic="FF496677" width="174" height="214" img="entity\undead\mummies\bust_mummy_head_dog_03.png" left="-14" right="35" top="-10" bottom="55" />
<sprite id="bust_mummy_head_dog_injured" offsetY="35" ic="FF0F202D" width="174" height="214" img="entity\undead\mummies\bust_mummy_head_dog_injured.png" left="-15" right="27" top="6" bottom="52" />
<sprite id="bust_mummy_eye_dog_glow" offsetY="35" ic="FFC9B897" width="174" height="214" img="entity\undead\mummies\bust_mummy_eye_dog_glow.png" left="-3" right="34" top="23" bottom="32" />
<sprite id="bust_mummy_head_bandage_dog_01" offsetY="35" ic="FF394751" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_dog_01.png" left="6" right="35" top="-5" bottom="34" />
<sprite id="bust_mummy_head_bandage_dog_01_damaged" offsetY="35" ic="FF384750" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_dog_01_damaged.png" left="6" right="35" top="-5" bottom="34" />
<sprite id="bust_mummy_head_bandage_dog_02" offsetY="35" ic="FF33424C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_dog_02.png" left="-13" right="34" top="7" bottom="43" />
<sprite id="bust_mummy_head_bandage_dog_02_damaged" offsetY="35" ic="FF32414B" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_dog_02_damaged.png" left="-13" right="34" top="7" bottom="43" />
<sprite id="bust_mummy_head_bandage_dog_03" offsetY="35" ic="FF32414A" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_dog_03.png" left="-15" right="31" top="5" bottom="49" />
<sprite id="bust_mummy_head_bandage_dog_03_damaged" offsetY="35" ic="FF303D47" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_dog_03_damaged.png" left="-15" right="31" top="5" bottom="49" />
<sprite id="bust_mummy_helmet_dog_01_01" offsetY="35" ic="FF25495F" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_01_01.png" left="-16" right="37" top="2" bottom="45" />
<sprite id="bust_mummy_helmet_dog_01_01_damaged" offsetY="35" ic="FF24475C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_01_01_damaged.png" left="-16" right="37" top="2" bottom="45" />
<sprite id="bust_mummy_helmet_dog_01_02" offsetY="35" ic="FF25475E" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_01_02.png" left="-16" right="37" top="2" bottom="45" />
<sprite id="bust_mummy_helmet_dog_01_02_damaged" offsetY="35" ic="FF24455C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_01_02_damaged.png" left="-16" right="37" top="2" bottom="45" />
<sprite id="bust_mummy_helmet_dog_02_01" offsetY="35" ic="FF203A56" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_01.png" left="-22" right="37" top="-22" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_01_damaged" offsetY="35" ic="FF1E364F" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_01_damaged.png" left="-22" right="37" top="-22" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_02" offsetY="35" ic="FF1D324D" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_02.png" left="-22" right="37" top="-21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_02_damaged" offsetY="35" ic="FF1C3249" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_02_damaged.png" left="-22" right="37" top="-21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_03" offsetY="35" ic="FF203C56" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_03.png" left="-14" right="35" top="21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_03_damaged" offsetY="35" ic="FF203A52" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_03_damaged.png" left="-14" right="35" top="21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_04" offsetY="35" ic="FF203F56" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_04.png" left="-14" right="35" top="21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_04_damaged" offsetY="35" ic="FF203D52" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_04_damaged.png" left="-14" right="35" top="21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_05" offsetY="35" ic="FF1B3241" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_05.png" left="-23" right="40" top="-21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_05_damaged" offsetY="35" ic="FF1B303F" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_05_damaged.png" left="-23" right="40" top="-21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_06" offsetY="35" ic="FF1B3041" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_06.png" left="-23" right="40" top="-21" bottom="74" />
<sprite id="bust_mummy_helmet_dog_02_06_damaged" offsetY="35" ic="FF1B3042" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_dog_02_06_damaged.png" left="-23" right="40" top="-21" bottom="74" />
<sprite id="bust_mummy_head_dog_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF435C68" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_dog_dead.png" left="-60" right="25" top="-61" bottom="12" />

<sprite id="bust_mummy_body_hippo_01" offsetY="35" ic="FF374657" width="174" height="214" img="entity\undead\mummies\bust_mummy_body_hippo_01.png" left="-45" right="53" top="-48" bottom="35" />
<sprite id="bust_mummy_body_hippo_01_injured" offsetY="35" ic="FF3E4C5E" width="174" height="214" img="entity\undead\mummies\bust_mummy_body_hippo_01_injured.png" left="-43" right="53" top="-46" bottom="35" />
<sprite id="bust_mummy_armor_hippo_01_01" offsetY="35" ic="FF2A363E" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_01_01.png" left="-45" right="54" top="-41" bottom="21" />
<sprite id="bust_mummy_armor_hippo_01_01_damaged" offsetY="35" ic="FF29353D" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_01_01_damaged.png" left="-45" right="54" top="-41" bottom="21" />
<sprite id="bust_mummy_armor_hippo_02_01" offsetY="35" ic="FF22364C" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_02_01.png" left="-44" right="51" top="-41" bottom="39" />
<sprite id="bust_mummy_armor_hippo_02_01_damaged" offsetY="35" ic="FF223549" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_02_01_damaged.png" left="-44" right="51" top="-41" bottom="39" />
<sprite id="bust_mummy_armor_hippo_02_02" offsetY="35" ic="FF21394F" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_02_02.png" left="-44" right="51" top="-41" bottom="34" />
<sprite id="bust_mummy_armor_hippo_02_02_damaged" offsetY="35" ic="FF20384D" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_02_02_damaged.png" left="-44" right="51" top="-41" bottom="34" />
<sprite id="bust_mummy_armor_hippo_03_01" offsetY="35" ic="FF1E3444" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_03_01.png" left="-10" right="33" top="-8" bottom="29" />
<sprite id="bust_mummy_armor_hippo_03_01_damaged" offsetY="35" ic="FF1E3341" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_armor_hippo_03_01_damaged.png" left="-10" right="33" top="-8" bottom="29" />
<sprite id="bust_mummy_body_bandage_hippo_01" offsetY="35" ic="FF344550" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_hippo_01.png" left="-45" right="53" top="-47" bottom="23" />
<sprite id="bust_mummy_body_bandage_hippo_01_damaged" offsetY="35" ic="FF344450" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_hippo_01_damaged.png" left="-45" right="53" top="-47" bottom="23" />
<sprite id="bust_mummy_body_bandage_hippo_02" offsetY="35" ic="FF364753" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_hippo_02.png" left="-41" right="44" top="-32" bottom="23" />
<sprite id="bust_mummy_body_bandage_hippo_02_damaged" offsetY="35" ic="FF364854" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_hippo_02_damaged.png" left="-41" right="44" top="-32" bottom="23" />
<sprite id="bust_mummy_body_bandage_hippo_03" offsetY="35" ic="FF34444F" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_hippo_03.png" left="-45" right="53" top="-47" bottom="23" />
<sprite id="bust_mummy_body_bandage_hippo_03_damaged" offsetY="35" ic="FF354550" width="174" height="214" img="entity\undead\mummies\armor\bust_mummy_body_bandage_hippo_03_damaged.png" left="-45" right="53" top="-47" bottom="23" />
<sprite id="bust_mummy_head_hippo_01" offsetY="35" ic="FF48697B" width="174" height="214" img="entity\undead\mummies\bust_mummy_head_hippo_01.png" left="-19" right="55" top="2" bottom="69" />
<sprite id="bust_mummy_head_hippo_injured" offsetY="35" ic="FF1B2933" width="174" height="214" img="entity\undead\mummies\bust_mummy_head_hippo_injured.png" left="-10" right="53" top="7" bottom="45" />
<sprite id="bust_mummy_eye_hippo_glow" offsetY="35" ic="FFC9B897" width="174" height="214" img="entity\undead\mummies\bust_mummy_eye_hippo_glow.png" left="-8" right="33" top="44" bottom="54" />
<sprite id="bust_mummy_head_bandage_hippo_01" offsetY="35" ic="FF32404A" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_hippo_01.png" left="-19" right="37" top="14" bottom="66" />
<sprite id="bust_mummy_head_bandage_hippo_01_damaged" offsetY="35" ic="FF313F49" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_hippo_01_damaged.png" left="-19" right="37" top="14" bottom="66" />
<sprite id="bust_mummy_head_bandage_hippo_02" offsetY="35" ic="FF34444F" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_hippo_02.png" left="-20" right="31" top="32" bottom="60" />
<sprite id="bust_mummy_head_bandage_hippo_02_damaged" offsetY="35" ic="FF33434E" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_hippo_02_damaged.png" left="-20" right="31" top="32" bottom="60" />
<sprite id="bust_mummy_head_bandage_hippo_03" offsetY="35" ic="FF374752" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_hippo_03.png" left="-3" right="44" top="4" bottom="45" />
<sprite id="bust_mummy_head_bandage_hippo_03_damaged" offsetY="35" ic="FF374651" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_head_bandage_hippo_03_damaged.png" left="-3" right="44" top="4" bottom="45" />
<sprite id="bust_mummy_helmet_hippo_01_01" offsetY="35" ic="FF2A384D" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_01.png" left="-34" right="27" top="7" bottom="86" />
<sprite id="bust_mummy_helmet_hippo_01_01_damaged" offsetY="35" ic="FF2A384C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_01_damaged.png" left="-34" right="27" top="7" bottom="86" />
<sprite id="bust_mummy_helmet_hippo_01_02" offsetY="35" ic="FF233A50" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_02.png" left="-34" right="27" top="7" bottom="87" />
<sprite id="bust_mummy_helmet_hippo_01_02_damaged" offsetY="35" ic="FF233A4F" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_02_damaged.png" left="-34" right="27" top="7" bottom="87" />
<sprite id="bust_mummy_helmet_hippo_01_03" offsetY="35" ic="FF26394C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_03.png" left="-34" right="27" top="7" bottom="88" />
<sprite id="bust_mummy_helmet_hippo_01_03_damaged" offsetY="35" ic="FF25374A" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_03_damaged.png" left="-34" right="27" top="7" bottom="88" />
<sprite id="bust_mummy_helmet_hippo_01_04" offsetY="35" ic="FF233A4E" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_04.png" left="-34" right="27" top="7" bottom="88" />
<sprite id="bust_mummy_helmet_hippo_01_04_damaged" offsetY="35" ic="FF23394C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_01_04_damaged.png" left="-34" right="27" top="7" bottom="88" />
<sprite id="bust_mummy_helmet_hippo_02_01" offsetY="35" ic="FF243C49" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_02_01.png" left="-22" right="56" top="4" bottom="48" />
<sprite id="bust_mummy_helmet_hippo_02_01_damaged" offsetY="35" ic="FF253D49" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_02_01_damaged.png" left="-22" right="56" top="4" bottom="48" />
<sprite id="bust_mummy_helmet_hippo_02_02" offsetY="35" ic="FF27222C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_02_02.png" left="-27" right="49" top="-27" bottom="23" />
<sprite id="bust_mummy_helmet_hippo_02_02_damaged" offsetY="35" ic="FF27222C" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_02_02_damaged.png" left="-27" right="49" top="-27" bottom="23" />
<sprite id="bust_mummy_helmet_hippo_03_01" offsetY="35" ic="FF566473" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_03_01.png" left="-3" right="13" top="66" bottom="79" />
<sprite id="bust_mummy_helmet_hippo_03_01_damaged" offsetY="35" ic="FF566473" width="174" height="214" img="entity\undead\mummies\helmets\bust_mummy_helmet_hippo_03_01_damaged.png" left="-3" right="13" top="66" bottom="79" />
<sprite id="bust_mummy_head_hippo_dead" offsetX="6" offsetY="10" f="64F6" f1="-15" f2="-15" ic="FF445F6C" width="191" height="185" img="entity\undead\mummies\bust_mummy_head_hippo_dead.png" left="-58" right="23" top="-66" bottom="16" />

<sprite id="bust_mummy_body_beast_dead" offsetY="12" f="64FF" ic="FF445B66" img="entity\undead\mummies\bust_mummy_body_beast_dead.png" left="-58" right="59" />
"""


def makeBrushes(path):
    dirpath = os.path.join(path, "unpacked", "legend_enemies")
    if not os.path.exists(dirpath):
        os.makedirs(dirpath)

    filepath = os.path.join(dirpath, "metadata.xml")
    F = open(filepath, "w")
    F.write('<brush name="gfx/legend_enemies.png" version="17">\n')
    F.write(enemies)

    for d in brush_only_layers:
        names = [d["name"]]
        if "min" in d:
            names = []
            for i in range(d["min"], d["max"] + 1):
                ind = "0" + str(i) if i < 10 else str(i)
                names.append(d["name"] + "_" + ind)

        for t in d["template"]:
            for name in names:
                if "suffix" in d:
                    name = name + "_" + d["suffix"]

                img = name
                if "img" in d:
                    img = d["img"]

                offsetX = 0
                if "offsetX" in d:
                    offsetX = d["offsetX"]

                f1 = 0
                if "f1" in d:
                    f1 = d["f1"]

                f2 = 0
                if "f2" in d:
                    f2 = d["f2"]

                opts = dict(
                    name=name,
                    w=d["w"],
                    h=d["h"],
                    left=d["left"],
                    right=d["right"],
                    top=d["top"],
                    bottom=d["bottom"],
                    offsetY=d["offsetY"],
                    offsetX=offsetX,
                    f1=f1,
                    f2=f2,
                    img=os.path.join("entity", d["entity"], img + ".png"),
                    # dead_path=os.path.join("..", "entity", "goblins", name + "_dead.png")
                )
                s = Template(t)
                text = s.substitute(opts)
                # Only replace forward slashes in img paths, not in "/>" endings
                text = re.sub(
                    r'img="([^"]*)"', lambda m: f'img="{m.group(1).replace("/", chr(92))}"', text
                )
                F.write(text)
    F.write("</brush>")
    F.close()


def generate_legend_enemies(base_path):
    path = str(base_path)  # Convert Path to string for compatibility

    makeBrushes(path)


def main():
    parser = argparse.ArgumentParser(description="Legends enemies brushes generator.")
    parser.add_argument("path", type=str, help="The base directory path")
    args = parser.parse_args()

    base_path = Path(args.path)
    generate_legend_enemies(base_path)


if __name__ == "__main__":
    main()
