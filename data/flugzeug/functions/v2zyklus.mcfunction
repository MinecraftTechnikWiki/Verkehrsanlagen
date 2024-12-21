# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
execute as @a[team=TMFlugz.2Pilot,gamemode=!spectator] if items entity @s weapon.* *[minecraft:custom_data~{EigFlugz.2Steuer:true}] run tag @s add EtiFlugz.2Ausgewaehlt

# Wenn der Spieler sich in die Lore gesetzt hat, erhält er ein Etikett zur Markierung.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] run tag @p[distance=..32,team=TMFlugz.2Pilot,nbt={RootVehicle:{Entity:{Tags:["EtiFlugz.2Halter"]} } }] add EtiEisenB.1Sitzen

# Eine Variable wird jeden tick hochgezählt und ab einem bestimmten wert wieder zurück gesetzt. Davon abhängig wird in der Steuern-Funktion das Fliegen ausgelöst.
scoreboard players add #VarFlugz.2Tick PZFlugz.2Wert 1
execute if score #VarFlugz.2Tick PZFlugz.2Wert matches 3.. run scoreboard players set #VarFlugz.2Tick PZFlugz.2Wert 0

# Die Steuern-Funktion wird vom Spieler aufgerufen und mit der Position des Flugzeugs.
execute as @a[team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt,tag=EtiEisenB.1Sitzen] at @s at @e[distance=..32,type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] run function flugzeug:v2steuern

# Es wird geprüft ob das Interaktionsobjekt vom spieler mit einem Linksklick angeklickt wurde, falls dem so ist, wird geprüft ob der Spieler nah beim Flugzeug ist oder nicht (Dritte-Person-Ansicht), davon abhängig wird dann die ansicht gewechselt.
execute as @e[type=minecraft:armor_stand,tag=EtiFlugz.2Halter,sort=nearest,limit=1] on passengers if data entity @s[type=minecraft:interaction,tag=EtiFlugz.2Klick] attack on attacker if entity @s[team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt,tag=EtiEisenB.1Sitzen] on vehicle on vehicle at @s[tag=EtiFlugz.2Halter] store success score @s PZFlugz.2Wert if entity @e[distance=..10,type=minecraft:marker,tag=EtiFlugz.2Flugzeug]

# Das Interaktionsobjekt wird wieder von seiner Linksklick-Eigenschaft zurück gesetzt, damit es erneut erfassen kann wenn der Spieler einen Linksklick durchführt.
execute as @e[type=minecraft:armor_stand,tag=EtiFlugz.2Halter,sort=nearest,limit=1] on passengers run data remove entity @s[type=minecraft:interaction,tag=EtiFlugz.2Klick] attack

# Wenn der Spieler in der Lore sitzt, wird die Dritte-Ansicht-Funktion geladen.
execute as @a[team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt,tag=EtiEisenB.1Sitzen] on vehicle on vehicle if score @s[tag=EtiFlugz.2Halter] PZFlugz.2Wert matches 1 on passengers on passengers if entity @s[team=TMFlugz.2Pilot] at @s run function flugzeug:v2dritte_ansicht

# Falls der Spieler in der dritten-Person-Ansicht (Puntkestand von eins) absteigt, wird er sofort wieder in die Lore gesetzt.
execute as @a[team=TMFlugz.2Pilot,tag=EtiFlugz.2Ausgewaehlt,tag=!EtiEisenB.1Sitzen] at @s if score @e[type=minecraft:armor_stand,tag=EtiFlugz.2Halter,sort=nearest,limit=1] PZFlugz.2Wert matches 1 run ride @s mount @e[type=minecraft:minecart,tag=EtiFlugz.2Sitz,sort=nearest,limit=1]

# Der Spieler bekommt das Etikett entfernt wenn er es besaß.
tag @p[team=TMFlugz.2Pilot,tag=EtiEisenB.1Sitzen] remove EtiEisenB.1Sitzen

# Der Spieler bekommt eine Titel-Nachricht über den Zustand des Steuers.
title @a[tag=EtiFlugz.2Ausgewaehlt,tag=!EtiFlugz.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]
title @a[tag=!EtiFlugz.2Ausgewaehlt,tag=EtiFlugz.2Auswahl] actionbar ["",{"text":"Steuer ausgewählt == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiFlugz.2Ausgewaehlt,tag=!EtiFlugz.2Auswahl] add EtiFlugz.2Auswahl
tag @a[tag=!EtiFlugz.2Ausgewaehlt,tag=EtiFlugz.2Auswahl] remove EtiFlugz.2Auswahl

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiFlugz.2Ausgewaehlt] remove EtiFlugz.2Ausgewaehlt
