# Es wird von der Position des Spielers aus geprüft, ob an der neuen Position Luft vorhanden ist, sodass dort das Flugzeug hingelangen kann und nur wenn die Prüfung erfolgreich ist, bekommt der Markierer das Etikett.
execute rotated ~ 0 if block ~ ~-10 ~ minecraft:air if block ^ ^ ^14 minecraft:air if block ^ ^ ^-14 minecraft:air if block ^-6 ^ ^14 minecraft:air if block ^6 ^ ^14 minecraft:air if block ^-6 ^ ^-14 minecraft:air if block ^6 ^ ^-14 minecraft:air run tag @s add EtiFlugz.2NeueRichtung

# Wenn der Markierer nicht das Etikett besitzt, wird eine Fehlermeldung ausgegeben und der Spieler wird an seine Ausgangsposition zurück teleportiert.
execute if entity @s[tag=!EtiFlugz.2NeueRichtung] run tellraw @p[distance=..32,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] ["Flugzeug.2:\n",{"text":"Das Flugzeug kann in diese Richtung nicht gedreht oder geflogen werden.","color":"red","bold":true}]
execute positioned as @s[tag=!EtiFlugz.2NeueRichtung] run teleport @p[distance=..3,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] ~ ~ ~

# Wenn der Spieler in der Lore sich in eine beliebige Richtung bewegen will, so wird deren Bewegung benutzt und in den Copiloten übertragen.
#execute as @p[tag=EtiFlugz.2Ausgewaehlt] store result entity @e[distance=..32,type=minecraft:villager,team=TMFlugz.2Pilot,sort=nearest,limit=1] Motion[0] double 0.00175 run data get entity @s Motion[0] 10000
#execute as @p[tag=EtiFlugz.2Ausgewaehlt] store result entity @e[distance=..32,type=minecraft:villager,team=TMFlugz.2Pilot,sort=nearest,limit=1] Motion[2] double 0.00175 run data get entity @s Motion[2] 10000

# Der Flugzeug-Markierer wird an der neuen Position des Spielers zentriert teleportiert, mit Blickrichtung.
teleport @s[tag=EtiFlugz.2NeueRichtung] ~ ~ ~ ~ ~

# Je nach Blickwinkel des Spielers bekommt der Flugzeug-Rüstungsständer den Namen Oben, Geradeaus oder Unten.
data modify entity @s[tag=EtiFlugz.2NeueRichtung,x_rotation=-90..-45] data."EigFlugz.2Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
data modify entity @s[tag=EtiFlugz.2NeueRichtung,x_rotation=-45..45] data."EigFlugz.2Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
data modify entity @s[tag=EtiFlugz.2NeueRichtung,x_rotation=45..90] data."EigFlugz.2Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen] at @s if entity @e[distance=0.8..1.4,team=TMFlugz.2Pilot,tag=EtiFlugz.2Steuer,x_rotation=-90..-45,sort=nearest,limit=1] run data merge entity @e[distance=..2,type=minecraft:armor_stand,tag=EtiFlugz.2Neigung,sort=nearest,limit=1] {CustomName:'{"bold":true,"color":"green","text":"Oben"}'}

#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen] at @s if entity @e[distance=0.8..1.4,team=TMFlugz.2Pilot,tag=EtiFlugz.2Steuer,x_rotation=-45..45,sort=nearest,limit=1] run data merge entity @e[distance=..2,type=minecraft:armor_stand,tag=EtiFlugz.2Neigung,sort=nearest,limit=1] {CustomName:'{"bold":true,"color":"aqua","text":"Geradeaus"}'}
#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen] at @s if entity @e[distance=0.8..1.4,team=TMFlugz.2Pilot,tag=EtiFlugz.2Steuer,x_rotation=45..90,sort=nearest,limit=1] run data merge entity @e[distance=..2,type=minecraft:armor_stand,tag=EtiFlugz.2Neigung,sort=nearest,limit=1] {CustomName:'{"bold":true,"color":"red","text":"Unten"}'}

# Der Flugzeug-Rüstungsständer wird an der neuen Position des Spielers zentriert teleportiert, mit Blickrichtung.
#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen] at @s at @e[distance=0.8..1.4,team=TMFlugz.2Pilot,tag=EtiFlugz.2Steuer,sort=nearest,limit=1] align xz run teleport @s ~0.5 ~ ~0.5 ~ ~

# Wenn der Rüstungsständer in eine Richtung schaut in die er bisher noch nicht geschaut hat (Name), wird er genau in die Himmelsrichtung ausgerichtet und bekommt als Namen den der Himmelsrichtung.
data merge entity @s[tag=EtiFlugz.2NeueRichtung,y_rotation=135..-135,name=!"Norden"] {CustomName:'{"bold":true,"color":"blue","text":"Norden"}',Rotation:[180.0f,0.0f]}
data merge entity @s[tag=EtiFlugz.2NeueRichtung,y_rotation=-135..-45,name=!"Osten"] {CustomName:'{"bold":true,"color":"gold","text":"Osten"}',Rotation:[270.0f,0.0f]}
data merge entity @s[tag=EtiFlugz.2NeueRichtung,y_rotation=-45..45,name=!"Süden"] {CustomName:'{"bold":true,"color":"blue","text":"Süden"}',Rotation:[0.0f,0.0f]}
data merge entity @s[tag=EtiFlugz.2NeueRichtung,y_rotation=45..135,name=!"Westen"] {CustomName:'{"bold":true,"color":"gold","text":"Westen"}',Rotation:[90.0f,0.0f]}

#execute as @e[tag=EtiFlugz.2NeueRichtung,y_rotation=135..-135,name=!"Norden"] run data merge entity @s {CustomName:'{"bold":true,"color":"blue","text":"Norden"}',Rotation:[180.0f,0.0f]}
#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen,y_rotation=-135..-45,name=!"Osten"] run data merge entity @s {CustomName:'{"bold":true,"color":"gold","text":"Osten"}',Rotation:[270.0f,0.0f]}
#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen,y_rotation=-45..45,name=!"Süden"] run data merge entity @s {CustomName:'{"bold":true,"color":"blue","text":"Süden"}',Rotation:[0.0f,0.0f]}
#execute as @e[type=minecraft:marker,tag=EtiFlugz.2Fliegen,y_rotation=45..135,name=!"Westen"] run data merge entity @s {CustomName:'{"bold":true,"color":"gold","text":"Westen"}',Rotation:[90.0f,0.0f]}

# Der Flugzeug-Markierer ruft die Flugzeug-Funktion auf, wenn dieser das Etikett bekommen hat, welches vergeben wird, wenn der Spieler mit dem Flugzeug fliegen möchte.
execute at @e[tag=EtiFlugz.2NeueRichtung] rotated ~ 0 run function flugzeug:v2flugzeug

# Das Etikett wird anschließend wieder entfernt.
tag @s[tag=EtiFlugz.2NeueRichtung] remove EtiFlugz.2NeueRichtung

execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] run teleport @e[distance=..5,type=minecraft:villager,tag=EtiFlugz.2Ausgewaehlt] ~ ~ ~
