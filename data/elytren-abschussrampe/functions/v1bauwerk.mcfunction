# Der Konstruktionsblock wird mit den wichtigsten Daten platziert.
setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",name:"elytren-abschussrampe:v1abschussrampe",posY:0} replace

# Abhängig der Blickrichtung des Rüstungsständers wird die Abschussrampe mit entsprechender Rotation platziert.
execute if entity @s[y_rotation=135..-135] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_180",posX:3,posZ:3}
execute if entity @s[y_rotation=-135..-45] run data merge block ~ ~ ~ {rotation:"COUNTERCLOCKWISE_90",posX:-3,posZ:3}
execute if entity @s[y_rotation=-45..45] run data merge block ~ ~ ~ {rotation:"NONE",posX:-3,posZ:-3}
execute if entity @s[y_rotation=45..135] run data merge block ~ ~ ~ {rotation:"CLOCKWISE_90",posX:3,posZ:-3}

# Der Redstone-Block über den Konstruktionsblock platziert, sodass die Abschussrampe errichtet wird.
setblock ~ ~1 ~ minecraft:redstone_block replace
