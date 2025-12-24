# An der Position des Rüstungsständers wird ein Konstruktionsblock samt Redstone-Block platziert, wodurch der Andockplatz entsteht.
setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",posX:-3,posY:0,posZ:-3,name:"luftschiff:v3andockplatz"} replace
setblock ~ ~1 ~ minecraft:redstone_block replace

# Ein Rüstungsständer wird erzeugt, der den Andockplatz markiert.
summon minecraft:armor_stand ~ ~2 ~ {Small:true,Invisible:true,Marker:true,NoGravity:true,Tags:["EtiLuftS.3Alle","EtiLuftS.3Andockplatz"]}

# Der Rüstungsständer wird entfernt.
kill @s
