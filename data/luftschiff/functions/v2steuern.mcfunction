# Der Luftschiff-Markierer wird so ausgerichtet wie der Spieler.
teleport @s ~ ~ ~ ~ ~

# abhängig der Ausrichtung, wird dem Markierer der entsprechende Richtungs-Wert in seine Daten gespeichert.
data modify entity @s[y_rotation=135.0..-134.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"blue","text":"Norden"}'
data modify entity @s[y_rotation=-135.0..-44.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"gold","text":"Osten"}'
data modify entity @s[y_rotation=-45.0..44.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"blue","text":"Süden"}'
data modify entity @s[y_rotation=45.0..134.9] data."EigLuftS.2Richtung" set value '{"bold":true,"color":"gold","text":"Westen"}'

# Ebenso der Neigungs-Wert, dieser wird auch in seinen Daten gespeichert.
data modify entity @s[x_rotation=-90.0..-30.0] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
data modify entity @s[x_rotation=-29.9..29.9] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
data modify entity @s[x_rotation=30.0..90.0] data."EigLuftS.2Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

# Der Markierer wird in eine der vier Himmelsrichtung ausgerichtet.
teleport @s[y_rotation=-45.0..44.9] ~ ~ ~ 0 0
teleport @s[y_rotation=45.0..134.9] ~ ~ ~ 90 0
teleport @s[y_rotation=135.0..-134.9] ~ ~ ~ 180 0
teleport @s[y_rotation=-135.0..-44.9] ~ ~ ~ 270 0

# Wenn der Spieler in der Mitte der Steuerfläche steht und in eine Richtung davon gelaufen ist, wird dies erfasst und die Fahren-Funktion geladen.
execute at @s if entity @e[distance=0.8..1.5,type=minecraft:marker,tag=EtiLuftS.2AltePosition,sort=nearest,limit=1] align xyz positioned ~0.5 ~ ~0.5 if block ^ ^ ^17 minecraft:air if block ^-9 ^ ^17 minecraft:air if block ^9 ^ ^17 minecraft:air if block ^ ^-2 ^17 minecraft:air if block ^-9 ^-2 ^17 minecraft:air if block ^9 ^-2 ^17 minecraft:air if block ^ ^14 ^17 minecraft:air if block ^-9 ^14 ^17 minecraft:air if block ^9 ^14 ^17 minecraft:air run function luftschiff:v2fahren

# Dem Spieler wird die Richtung und Neigung in der Titel-Nachricht angezeigt.
title @p[distance=..3,team=TMLuftS.2Pilot,tag=EtiLuftS.2Ausgewaehlt] actionbar ["",{"text":"richtung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigLuftS.2Richtung\"","interpret":true}," ",{"text":"neigung == ","color":"gray","bold":true},{"entity":"@s","nbt":"data.\"EigLuftS.2Neigung\"","interpret":true}]
