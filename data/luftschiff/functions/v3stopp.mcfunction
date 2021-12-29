# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZLuftS.3Steuer
scoreboard objectives remove PZLuftS.3Leine

# Das Team wird entfernt.
team remove TMLuftS.3Pilot

# Spieler die sich nicht im Kreativmodus befanden werden in diesen, in einem Umkreis von 25 Blöcken, gesetzt.
gamemode creative @a[distance=..15,gamemode=!creative]

# Der Andockplatz, das Luftschiff wie auch die Andockleine werden entfernt.
execute at @e[tag=EtiLuftS.3Andockplatz] run fill ~-3 ~-2 ~-3 ~3 ~ ~3 minecraft:air replace
execute at @e[tag=EtiLuftS.3Luftschiff] rotated ~ 0 run fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace #luftschiff:v3drop-bloecke
execute at @e[tag=EtiLuftS.3Luftschiff] rotated ~ 0 run fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace
execute at @e[type=minecraft:marker,tag=EtiLuftS.3Kette] run fill ~ ~ ~ ~ ~1 ~ minecraft:air replace minecraft:oak_fence

# Alle Gegenstände für das Luftschiff werden aus dem Inventar der Spielers entfernt.
clear @a minecraft:wooden_sword{EigLuftS.3Alle:true}
clear @a minecraft:armor_stand{EigLuftS.3Alle:true}
clear @a minecraft:coal{EigLuftS.3Alle:true}
clear @a minecraft:lead{EigLuftS.3Alle:true}

# Falls ein Gegenstand auf den Boden gedroppt wurde, erhält das ein Etikett. Alle Objekte für das Luftschiff werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigLuftS.3Alle:true} } }] add EtiLuftS.3Alle
kill @e[tag=EtiLuftS.3Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
