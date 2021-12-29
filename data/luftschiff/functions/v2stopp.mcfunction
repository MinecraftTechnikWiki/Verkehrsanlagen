# Das Team wird gelöscht.
team remove TMLuftS.2Pilot

# Das Holzschwert wird aus dem Inventar entfernt.
clear @a minecraft:wooden_sword{EigLuftS.2Alle:true}

# Das Luftschiff an der Position des Luftschiffs-Rüstungsständers wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] rotated ~ 0 run fill ~17 ~15 ~17 ~-17 ~-4 ~-17 minecraft:air replace #luftschiff:v2drop-bloecke
execute at @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] rotated ~ 0 run fill ~17 ~15 ~17 ~-17 ~-4 ~-17 minecraft:air replace

# Alle Rüstungsständer werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLuftS.2Alle:true} } }] add EtiLuftS.2Alle
kill @e[tag=EtiLuftS.2Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
