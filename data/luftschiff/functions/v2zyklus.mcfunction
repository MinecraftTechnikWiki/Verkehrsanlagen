# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
execute as @a[team=TMLuftS.2Pilot,gamemode=!spectator] if items entity @s weapon.* *[minecraft:custom_data~{EigLuftS.2Steuer:true}] run tag @s add EtiLuftS.2Ausgewaehlt

# Spieler die das Etikett besitzen laden von sich aus die Steuern-Funktion.
execute as @a[tag=EtiLuftS.2Ausgewaehlt] at @s if block ~ ~-1 ~ minecraft:oak_trapdoor[open=false] as @e[distance=..2,type=minecraft:marker,tag=EtiLuftS.2Luftschiff] align xyz positioned ~0.5 ~ ~0.5 run function luftschiff:v2steuern

# Dem Spieler wird eine Titel-Nachricht angezeigt, die den aktuellen Zustand der Steuerung anzeigt.
title @a[tag=EtiLuftS.2Ausgewaehlt,tag=!EtiLuftS.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]
title @a[tag=!EtiLuftS.2Ausgewaehlt,tag=EtiLuftS.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiLuftS.2Ausgewaehlt,tag=!EtiLuftS.2Auswahl] add EtiLuftS.2Auswahl
tag @a[tag=!EtiLuftS.2Ausgewaehlt,tag=EtiLuftS.2Auswahl] remove EtiLuftS.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiLuftS.2Ausgewaehlt] remove EtiLuftS.2Ausgewaehlt
