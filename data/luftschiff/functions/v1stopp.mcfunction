# Das Punkte-Ziel wird wieder gelöscht.
scoreboard objectives remove PZLuftS.1Wert

# Das Team wird gelöscht.
team remove TMLuftS.1Pilot

clear @a minecraft:wooden_sword{EigLuftS.1Alle:true}

tag @a[tag=EtiLuftS.1Auswahl] remove EtiLuftS.1Auswahl

# Das Luftschiff an der Position des Luftschiffs-Rüstungsständers wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff] rotated ~ 0 run fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace #luftschiff:v1drop-bloecke
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff] rotated ~ 0 run fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace

# Alle Rüstungsständer werden gelöscht.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLuftS.1Alle:true} } }] add EtiLuftS.1Alle
kill @e[tag=EtiLuftS.1Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
