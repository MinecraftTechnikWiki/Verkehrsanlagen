# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
execute as @a[team=TMFlugz.1Pilot] if items entity @s weapon.* *[minecraft:custom_data~{EigFlugz.1Steuer:true}] run tag @s add EtiFlugz.1Ausgewaehlt

# Spieler die das Steuer gerade ausgewählt haben oder Schleichen erhalten einen Wert der dafür sorgt, dass die Auslöser-funktion ausgelöst wird.
scoreboard players set @a[tag=EtiFlugz.1Ausgewaehlt,tag=!EtiFlugz.1Auswahl] PZFlugz.1Wert -99
scoreboard players set @a[tag=EtiFlugz.1Ausgewaehlt,scores={PZFlugz.1Shift=1..},gamemode=spectator] PZFlugz.1Wert -99
scoreboard players set @a[tag=EtiFlugz.1Ausgewaehlt,scores={PZFlugz.1Shift=1..}] PZFlugz.1Shift 0

# Spieler die das Etikett besitzen, laden von sich aus die Auslöser-Funktion.
execute as @a[tag=EtiFlugz.1Ausgewaehlt] unless entity @s[scores={PZFlugz.1Wert=0}] at @s as @e[distance=..32,type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run function flugzeug:v1ausloeser

# Spieler die das Steuer nicht mehr ausgewählt haben, erhalten eine Titel-Nachricht.
title @a[tag=!EtiFlugz.1Ausgewaehlt,tag=EtiFlugz.1Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiFlugz.1Ausgewaehlt,tag=!EtiFlugz.1Auswahl] add EtiFlugz.1Auswahl
tag @a[tag=!EtiFlugz.1Ausgewaehlt,tag=EtiFlugz.1Auswahl] remove EtiFlugz.1Auswahl

# Zur einfacheren Bestimmung des Wahrheitswertes des Tempomats, wird die Tempomat-Eigenschaft in den Namen des Flugzeug-Markierers kopiert.
execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug] run data modify entity @s CustomName set from entity @s data."EigFlugz.1Tempomat"

# Wenn sich in der Nähe des Flugzeug-Markierers kein Spieler aufhält der das Schwert ausgewählt hat, wird, falls der Tempomat aktiv ist, dieser deaktiviert, in dem die Eigenschaft geändert wird.
execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,name="wahr"] at @s unless entity @p[distance=..32,team=TMFlugz.1Pilot,tag=EtiFlugz.1Ausgewaehlt] run data modify entity @s data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'

# Wenn der Tempomat eingeschaltet ist, wird dem Spieler der Wert zwölf gegeben, damit das Flugzeug in die entsprechende Richtung automatisch fliegt.
scoreboard players add #VarFlugz.1Tick PZFlugz.1Wert 1
execute if score #VarFlugz.1Tick PZFlugz.1Wert matches 3.. at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,name="wahr"] run scoreboard players set @p[distance=..32,tag=EtiFlugz.1Ausgewaehlt,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=0}] PZFlugz.1Wert 12
execute if score #VarFlugz.1Tick PZFlugz.1Wert matches 3.. run scoreboard players set #VarFlugz.1Tick PZFlugz.1Wert 0

# Wenn der Spieler in der dritten-Person-Ansicht das Flugzeug steuert, wird vom Flugzeug-Markierer aus die Dritte-Ansicht-Funktion geladen.
execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,tag=EtiFlugz.1Aussenansicht,sort=nearest,limit=1] at @s run function flugzeug:v1dritte_ansicht

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiFlugz.1Ausgewaehlt] remove EtiFlugz.1Ausgewaehlt
