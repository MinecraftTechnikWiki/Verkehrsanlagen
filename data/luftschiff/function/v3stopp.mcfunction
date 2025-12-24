# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZLuftS.3Steuer
scoreboard objectives remove PZLuftS.3Leine

# Das Team wird entfernt.
team remove TMLuftS.3Pilot

# Spieler die sich nicht im Kreativmodus befanden werden in diesen, in einem Umkreis von 25 Blöcken, gesetzt.
gamemode creative @a[distance=..15,gamemode=!creative]

# Der Andockplatz, das Luftschiff wie auch die Andockleine werden entfernt.
execute at @e[tag=EtiLuftS.3Andockplatz] run fill ~-3 ~-2 ~-3 ~3 ~ ~3 minecraft:air replace
execute at @e[tag=EtiLuftS.3Luftschiff] rotated ~ 0 run fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace #luftschiff:v3droppen
execute at @e[tag=EtiLuftS.3Luftschiff] rotated ~ 0 run fill ~15 ~15 ~15 ~-15 ~-4 ~-15 minecraft:air replace
execute at @e[type=minecraft:marker,tag=EtiLuftS.3Kette] run fill ~ ~ ~ ~ ~1 ~ minecraft:air replace minecraft:oak_fence

# Alle Gegenstände für das Luftschiff werden aus dem Inventar der Spielers entfernt.
clear @a *[minecraft:custom_data~{EigLuftS.3Alle:true}]

# Falls ein Gegenstand auf den Boden gedroppt wurde, wird er entfernt. Alle Objekte für das Luftschiff werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigLuftS.3Alle:true}] run kill @s
kill @e[tag=EtiLuftS.3Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
