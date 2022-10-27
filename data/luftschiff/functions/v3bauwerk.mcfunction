# An der Position des Rüstungsständers wird ein Konstruktionsblock samt Redstone-Block platziert, wodurch der Andockplatz entsteht.
setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",posX:-3,posY:0,posZ:-3,name:"luftschiff:v3andockplatz"} replace
setblock ~ ~1 ~ minecraft:redstone_block replace

summon minecraft:armor_stand ~ ~2 ~ {Small:true,Invisible:true,Marker:true,NoGravity:true,Tags:["EtiLuftS.3Alle","EtiLuftS.3Andockplatz"]}

# ,Passengers:[{id:"minecraft:chest_minecart",CustomNameVisible:true,CustomName:'{"text":"Andockplatz","bold":true}',Items:[{Slot:13b,id:"minecraft:lead",Count:1b},{Slot:22b,id:"minecraft:white_wool",Count:1b}],Tags:["EtiLuftS.3Alle","EtiLuftS.3Menu"]}]

kill @s

# Der Rüstungsständer wird um zwei Meter nach oben teleportiert und das Etikett wird entfernt.
#teleport @s ~ ~2 ~
#tag @s remove EtiLuftS.3Bauwerk
