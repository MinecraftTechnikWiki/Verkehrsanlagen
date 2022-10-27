# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
tag @a[team=TMLuftS.2Pilot,nbt={SelectedItem:{tag:{EigLuftS.2Steuer:true} } }] add EtiLuftS.2Ausgewaehlt

# Spieler die das Etikett besitzen laden von sich aus die Sensor-Funktion.
execute as @a[tag=EtiLuftS.2Ausgewaehlt,gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:oak_trapdoor[open=false] as @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2Luftschiff] align xyz positioned ~0.5 ~ ~0.5 run function luftschiff:v2steuern
##execute as @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] at @s at @p[distance=0.8..1.5,tag=EtiLuftS.2Ausgewaehlt,gamemode=!spectator] if block ~ ~-1 ~ minecraft:oak_trapdoor[open=false] align xyz positioned ~0.5 ~ ~0.5 run function luftschiff:v2steuern

title @a[tag=EtiLuftS.2Ausgewaehlt,tag=!EtiLuftS.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]
title @a[tag=!EtiLuftS.2Ausgewaehlt,tag=EtiLuftS.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiLuftS.2Ausgewaehlt,tag=!EtiLuftS.2Auswahl] add EtiLuftS.2Auswahl
tag @a[tag=!EtiLuftS.2Ausgewaehlt,tag=EtiLuftS.2Auswahl] remove EtiLuftS.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiLuftS.2Ausgewaehlt] remove EtiLuftS.2Ausgewaehlt
