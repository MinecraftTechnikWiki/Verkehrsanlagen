# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
execute as @a[team=TMLuftS.1Pilot,gamemode=!spectator] if items entity @s weapon.* *[minecraft:custom_data~{EigLuftS.1Steuer:true}] run tag @s add EtiLuftS.1Ausgewaehlt

# Wenn der Spieler gerade das steuer auswählt, wird ihm ein funktionsloser wert gegeben, der aber dafür sorgt, dass die Auslöser-funktion gestartet wird.
scoreboard players set @a[tag=EtiLuftS.1Ausgewaehlt,tag=!EtiLuftS.1Auswahl] PZLuftS.1Wert -99

# Spieler die das Etikett besitzen und eine Schaltfläche angeklickt haben laden von sich aus die Auslöser-Funktion.
execute as @a[tag=EtiLuftS.1Ausgewaehlt] unless entity @s[scores={PZLuftS.1Wert=0}] at @s as @e[distance=..5,type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] run function luftschiff:v1ausloeser

# Spieler die das Steuer gerade nicht mehr ausgewählt haben, bekommen eine Titel-Nachricht.
title @a[tag=!EtiLuftS.1Ausgewaehlt,tag=EtiLuftS.1Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiLuftS.1Ausgewaehlt,tag=!EtiLuftS.1Auswahl] add EtiLuftS.1Auswahl
tag @a[tag=!EtiLuftS.1Ausgewaehlt,tag=EtiLuftS.1Auswahl] remove EtiLuftS.1Auswahl

# Zur einfacheren Prüfung des Wahrheitswerts für den tempomaten, wird diese Eigenschaft in den Namen des Markierers gespeichert.
execute as @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff] run data modify entity @s CustomName set from entity @s data."EigLuftS.1Tempomat"

# Wenn sich in der Nähe des Luftschiffs-Markierers kein Spieler aufhält der das Schwert ausgewählt hat, wird, falls der Tempomat aktiv ist, dieser deaktiviert, in dem die NBT-Eigenschaft geändert wird.
execute as @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,name="wahr"] at @s unless entity @p[distance=..5,tag=EtiLuftS.1Ausgewaehlt] run data modify entity @s data."EigLuftS.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'

# Wenn der Spieler den Tempomat aktiviert hat, wird alle paar Ticks ihm ein wert gegeben, der dazu führt, dass das Luftschiff weiter fährt.
scoreboard players add #PZLuftS.1Tick PZLuftS.1Wert 1
execute if score #PZLuftS.1Tick PZLuftS.1Wert matches 4.. at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,name="wahr"] run scoreboard players set @p[distance=..5,tag=EtiLuftS.1Ausgewaehlt,scores={PZLuftS.1Wert=0}] PZLuftS.1Wert 10
execute if score #PZLuftS.1Tick PZLuftS.1Wert matches 4.. run scoreboard players set #PZLuftS.1Tick PZLuftS.1Wert 0

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiLuftS.1Ausgewaehlt] remove EtiLuftS.1Ausgewaehlt
