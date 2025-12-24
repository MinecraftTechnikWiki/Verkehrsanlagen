# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZFlugz.2Wert

# Das Team der Piloten wird entfernt.
team remove TMFlugz.2Pilot

# Das Holzschwert mit entsprechender Eigenschaft wird wieder entfernt.
clear @a minecraft:wooden_sword[minecraft:custom_data~{EigFlugz.2Alle:true}]

# Das Flugzeug wird durch Luft ersetzt und die droppenden Blöcke werden zuvor entfernt.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] run fill ^-14 ^-3 ^-14 ^14 ^8 ^14 minecraft:air replace #flugzeug:v2droppen
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] run fill ^-14 ^-3 ^-14 ^14 ^8 ^14 minecraft:air replace

# Falls das Holzschwert gedroppt wurde, so wird es samt aller Flugzeug-Objekte entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigFlugz.2Alle:true}] run kill @s
kill @e[tag=EtiFlugz.2Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
