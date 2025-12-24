# Je nach dem ob der Spieler beim Andockplatz oder beim Luftschiff ist bekommt der entsprechende Spieler ein Etikett um das zu vermerken.
execute if entity @n[distance=..15,type=minecraft:marker,tag=EtiLuftS.3Luftschiff] if entity @n[type=minecraft:armor_stand,tag=EtiLuftS.3Andockplatz] run tag @s add EtiLuftS.3AndockenAndockplatz
execute if entity @n[distance=..15,type=minecraft:armor_stand,tag=EtiLuftS.3Andockplatz] if entity @n[type=minecraft:marker,tag=EtiLuftS.3Luftschiff] run tag @s add EtiLuftS.3AndockenLuftschiff

# Wenn der Spieler auf dem Luftschiff war, wird er zum Andockplatz teleport, umgekehrt wird er zum Luftschiff teleportiert.
execute at @n[type=minecraft:armor_stand,tag=EtiLuftS.3Andockplatz] run teleport @s[tag=EtiLuftS.3AndockenAndockplatz] ~ ~-1.5 ~1
teleport @s[tag=EtiLuftS.3AndockenLuftschiff] @n[type=minecraft:marker,tag=EtiLuftS.3Luftschiff]

# Wenn der Spieler vom Luftschiff zum Andockplatz gelangt wird noch eine Kette aus Zäunen bis zum Andockplatz erstellt, umgekehrt wird diese wieder entfernt wenn der Spieler zum Luftschiff will.
execute if entity @s[tag=EtiLuftS.3AndockenAndockplatz] at @n[distance=..15,type=minecraft:marker,tag=EtiLuftS.3Luftschiff] facing entity @n[type=minecraft:armor_stand,tag=EtiLuftS.3Andockplatz] eyes positioned ^ ^ ^2 run function luftschiff:v3andocken_kette
execute if entity @s[tag=EtiLuftS.3AndockenLuftschiff] at @e[type=minecraft:marker,tag=EtiLuftS.3Kette] run fill ~ ~ ~ ~ ~1 ~ minecraft:air replace minecraft:oak_fence
execute if entity @s[tag=EtiLuftS.3AndockenLuftschiff] run kill @e[type=minecraft:marker,tag=EtiLuftS.3Kette]

# Die beiden Etiketten werden wieder entfernt da sie nicht mehr benötigt werden.
tag @s[tag=EtiLuftS.3AndockenAndockplatz] remove EtiLuftS.3AndockenAndockplatz
tag @s[tag=EtiLuftS.3AndockenLuftschiff] remove EtiLuftS.3AndockenLuftschiff

# Damit der Spieler die Leine wieder bekommt wird ihm ein Wert -20 gegeben.
scoreboard players set @s PZLuftS.3Leine -20

# Die geworfene Leine wird entfernt.
kill @n[distance=..3,type=item,nbt={Item:{id:"minecraft:lead",components:{"minecraft:custom_data":{EigLuftS.3Alle:true} } } }]
