# Die Punkte-Ziele werden entfernt.
scoreboard objectives remove PZFlugz.1Wert
scoreboard objectives remove PZFlugz.1Shift

# Der Spieler wird wieder in den Krativmodus zurück versetzt.
gamemode creative @a[team=TMFlugz.1Pilot,gamemode=spectator]

# Die Mannschaft der Piloten wird entfernt.
team remove TMFlugz.1Pilot

# Das Holzschwert wird entfernt.
clear @a minecraft:wooden_sword[minecraft:custom_data~{EigFlugz.1Alle:true}]

# Das eventuell vorhandene Etikett wird wieder entfernt.
tag @a[tag=EtiFlugz.1Auswahl] remove EtiFlugz.1Auswahl

# Das Flugzeug wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug] run fill ^-10 ^-1 ^-15 ^10 ^3 ^5 minecraft:air replace #flugzeug:v1droppen
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug] run fill ^-10 ^-1 ^-15 ^10 ^3 ^5 minecraft:air replace

# Die Akazientüren und -druckplatten werden mit einem Etikett ausgestattet und anschließend werden alle Flugzeug-Objekte entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigFlugz.1Alle:true}] run kill @s
kill @e[tag=EtiFlugz.1Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
