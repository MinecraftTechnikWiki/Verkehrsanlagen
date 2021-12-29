# Es wird von der Position des Spielers aus geprüft ob an der neuen Position Luft vorhanden ist, sodass dort das Luftschiff hingelangen kann und nur wenn die Prüfung erfolgreich ist, bekommt der Markierer das Etikett.
execute rotated ~ 0 if block ~ ~-10 ~ minecraft:air if block ^ ^ ^14 minecraft:air if block ^ ^ ^-14 minecraft:air if block ^-6 ^ ^14 minecraft:air if block ^6 ^ ^14 minecraft:air if block ^-6 ^ ^-14 minecraft:air if block ^6 ^ ^-14 minecraft:air run tag @s add EtiLuftS.2NeueRichtung

# Wenn der Markierer nicht das Etikett besitzt, wird eine Fehlermeldung ausgegeben und der Spieler wird an seine Ausgangsposition zurück teleportiert.
execute if entity @s[tag=!EtiLuftS.2NeueRichtung] run tellraw @p[distance=..2,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] ["Luftschiff.2:\n",{"text":"Das Schiff kann in diese Richtung nicht gedreht oder gefahren werden.","color":"red","bold":true}]
execute positioned as @s[tag=!EtiLuftS.2NeueRichtung] run teleport @p[distance=..2,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] ~ ~ ~

# Der Luftschiff-Markierer wird an der neuen Position des Spielers zentriert teleportiert, mit Blickrichtung.
teleport @s[tag=EtiLuftS.2NeueRichtung] ~ ~ ~ ~ ~

# Je nach Blickwinkel des Spielers bekommt der Luftschiff-Rüstungsständer den Namen Oben, Geradeaus oder Unten.
data modify entity @s[tag=EtiLuftS.2NeueRichtung,x_rotation=-90..-45] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
data modify entity @s[tag=EtiLuftS.2NeueRichtung,x_rotation=-45..45] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
data modify entity @s[tag=EtiLuftS.2NeueRichtung,x_rotation=45..90] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

# Damit eine einfache Namensprüfung stattfinden kann, wird die Richtung in den Namen gespeichert.
data modify entity @s[tag=EtiLuftS.2NeueRichtung] CustomName set from entity @s data."EigLuftS.2Richtung"

# Wenn der Markierer in eine Richtung schaut in die er bisher noch nicht geschaut hat, wird er genau in die Himmelsrichtung ausgerichtet und bekommt als Namen den der Himmelsrichtung.
data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=135..-135,name=!"Norden"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"blue","text":"Norden"}'},Rotation:[180.0f,0.0f]}
data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=-135..-45,name=!"Osten"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"gold","text":"Osten"}'},Rotation:[270.0f,0.0f]}
data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=-45..45,name=!"Süden"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"blue","text":"Süden"}'},Rotation:[0.0f,0.0f]}
data merge entity @s[tag=EtiLuftS.2NeueRichtung,y_rotation=45..135,name=!"Westen"] {data:{EigLuftS.2Richtung:'{"bold":true,"color":"gold","text":"Westen"}'},Rotation:[90.0f,0.0f]}

# Der Luftschiff-Markierer ruft die Luftschiff-Funktion auf, wenn der Spieler mit dem Luftschiff fahren will.
execute at @s[tag=EtiLuftS.2NeueRichtung] rotated ~ 0 run function luftschiff:v2luftschiff

# Das Etikett wird anschließend wieder entfernt.
tag @s[tag=EtiLuftS.2NeueRichtung] remove EtiLuftS.2NeueRichtung
