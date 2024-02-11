# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZFlugz.1Wert

gamemode creative @a[team=TMFlugz.1Pilot,gamemode=spectator]

# Die Mannschaft der Piloten wird entfernt.
team remove TMFlugz.1Pilot

clear @a minecraft:wooden_sword{EigFlugz.1Alle:true}

tag @a[tag=EtiFlugz.1Auswahl] remove EtiFlugz.1Auswahl

# Das Flugzeug wird durch Luft ersetzt.
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug] run fill ^-10 ^-1 ^-15 ^10 ^3 ^5 minecraft:air replace #flugzeug:v1droppen
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug] run fill ^-10 ^-1 ^-15 ^10 ^3 ^5 minecraft:air replace

# Die Akazientüren und -druckplatten werden mit einem Etikett ausgestattet und anschließend werden alle Flugzeug-Objekte entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigFlugz.1Alle:true} } }] add EtiFlugz.1Alle
kill @e[tag=EtiFlugz.1Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
