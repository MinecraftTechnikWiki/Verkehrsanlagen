# Das Team der Piloten wird entfernt.
team remove TMFlugz.2Pilot

# Das Holzschwert mit entsprechender Eigenschaft wird wieder entfernt.
clear @a minecraft:wooden_sword{EigFlugz.2Alle:true}

# Das Flugzeug wird durch Luft ersetzt und die droppenden Blöcke werden zuvor entfernt.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] rotated ~ 0 run fill ~23 ~10 ~23 ~-23 ~-3 ~-23 minecraft:air replace #flugzeug:v2drop-bloecke
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] rotated ~ 0 run fill ~23 ~10 ~23 ~-23 ~-3 ~-23 minecraft:air replace

# Falls das Holzschwert gedroppt wurde, erhält es ein Etikett und wird mit samt aller Flugzeug-Objekte entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigFlugz.2Alle:true} } }] add EtiFlugz.2Alle
kill @e[tag=EtiFlugz.2Alle]

# Der Chunk wird deaktiviert.
forceload remove ~ ~
