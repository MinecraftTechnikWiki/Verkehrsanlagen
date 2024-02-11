# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
tag @a[team=TMFlugz.2Pilot,gamemode=!spectator,nbt={SelectedItem:{tag:{EigFlugz.2Steuer:true} } }] add EtiFlugz.2Ausgewaehlt

# Nur wenn der Spieler das Holzschwert ausgewählt hat, bekommt er ein Etikett, wenn er in der Nähe der Lore sich befindet, die auf dem Halter-Rüstungsständer sitzt. Der Copilot erhält dann auch das Etikett.
execute at @p[team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] run tag @e[distance=..32,type=minecraft:villager,team=TMFlugz.2Pilot] add EtiFlugz.2Ausgewaehlt

# Der Copilot wird an die Position des Spielers teleportiert, wenn dieser in der Nähe ist und nicht in der Aussenansicht sich befindet.
#execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] at @p[distance=..3,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] run teleport @e[distance=..3,type=minecraft:villager,tag=EtiFlugz.2Ausgewaehlt] ~ ~ ~ ~ ~

# Wenn der Spieler in der Lore sich in eine beliebige Richtung bewegen will, so wird deren Bewegung benutzt und in den Copiloten übertragen.
execute as @p[tag=EtiFlugz.2Ausgewaehlt] store result entity @e[distance=..32,type=minecraft:villager,team=TMFlugz.2Pilot,sort=nearest,limit=1] Motion[0] double 0.00175 run data get entity @s Motion[0] 10000
execute as @p[tag=EtiFlugz.2Ausgewaehlt] store result entity @e[distance=..32,type=minecraft:villager,team=TMFlugz.2Pilot,sort=nearest,limit=1] Motion[2] double 0.00175 run data get entity @s Motion[2] 10000

# Nur wenn der Spieler sich etwas mehr als einen halben Meter vom Flugzeug-Rüstungsständer entfernt und dabei auf roten Beton (Teil des Flugzeugs) steht, wird dem Rüstungsständer ein Etikett gegeben.
execute as @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] at @s at @e[distance=0.8..1.4,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt,sort=nearest,limit=1] if block ~ ~-1 ~ minecraft:red_concrete run function flugzeug:v2fliegen

# Der Rüstungsständer wie auch der Spieler bekommen das jeweilige Etikett entfernt wenn sie es besaßen.
tag @e[type=minecraft:villager,team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt] remove EtiFlugz.2Ausgewaehlt

title @a[tag=EtiFlugz.2Ausgewaehlt,tag=!EtiFlugz.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]
title @a[tag=!EtiFlugz.2Ausgewaehlt,tag=EtiFlugz.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiFlugz.2Ausgewaehlt,tag=!EtiFlugz.2Auswahl] add EtiFlugz.2Auswahl
tag @a[tag=!EtiFlugz.2Ausgewaehlt,tag=EtiFlugz.2Auswahl] remove EtiFlugz.2Auswahl

# Nur wenn der Spieler das Etikett noch nicht besitzt und in einer Lore sitzt, die auf dem Halter-Rüstungsständer sitzt, dann erhält er das Etikett.
tag @p[team=TMFlugz.2Pilot,nbt={RootVehicle:{Entity:{Tags:["EtiFlugz.2Halter"]} } }] add EtiFlugz.2Ansicht

# Nur wenn der Spieler nicht in der Lore sitzt, wird die Lore samt Halter-Rüstungsständer zum Copiloten teleportiert.
execute unless entity @p[tag=EtiFlugz.2Ansicht] at @e[type=minecraft:villager,team=TMFlugz.2Pilot] run teleport @e[distance=..32,type=minecraft:armor_stand,tag=EtiFlugz.2Halter] ~ ~ ~

# Wenn der Spieler in der Lore sitzt, wird die Dritte-Ansicht-Funktion geladen.
execute as @p[tag=EtiFlugz.2Ansicht] at @s run function flugzeug:v2dritte_ansicht

# Wenn der Spieler nicht mehr in der Lore sitzt, wird er wieder zum Copiloten teleportiert.
execute at @e[type=minecraft:villager,team=TMFlugz.2Pilot] run teleport @p[distance=..32,tag=!EtiFlugz.2Ansicht,tag=EtiFlugz.2Setzen] ~ ~ ~
#tag @p[tag=EtiFlugz.2Ansicht,nbt=!{RootVehicle:{} }] remove EtiFlugz.2Ansicht

tag @p[tag=EtiFlugz.2Ansicht,tag=!EtiFlugz.2Setzen] add EtiFlugz.2Setzen
tag @p[tag=!EtiFlugz.2Ansicht,tag=EtiFlugz.2Setzen] remove EtiFlugz.2Setzen


tag @p[tag=EtiFlugz.2Ansicht] remove EtiFlugz.2Ansicht

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiFlugz.2Ausgewaehlt] remove EtiFlugz.2Ausgewaehlt
