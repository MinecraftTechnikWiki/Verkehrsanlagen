# Wenn die Abschussrampe platziert wurde oder abgebaut wurde, wird die Bauwerks-Funktion geladen.
execute at @e[type=minecraft:armor_stand,tag=EtiElyAb.1Bauwerk] if block ~ ~ ~ minecraft:air as @p[distance=..5] run function elytren-abschussrampe:v1bauwerk

# Nach zwei Ticks ist der Spieler weit ab vom Boden, sodass dann geprüft werden kann, ob der Spieler auf dem Boden ist oder keine Elytren mehr im Rüstungsslot hat. Nur dann wird die Landungs-Funktion geladen.
execute as @a[tag=EtiElyAb.1Abflug,scores={PZElyAb.1Gleiten=2..}] unless entity @s[nbt=!{OnGround:true},nbt={Inventory:[{Slot:102b,id:"minecraft:elytra"}]}] run function elytren-abschussrampe:v1landung

# Wenn sich in der Nähe der Abschussrampe Spieler aufhalten, so wird geprüft ob diese tatsächlich auf der Rampe stehen und nur dann wird die Abflug-Funktion geladen.
execute at @e[type=minecraft:armor_stand,tag=EtiElyAb.1Bauwerk] positioned ~ ~2 ~ as @a[distance=..2,tag=!EtiElyAb.1Abflug,nbt=!{Inventory:[{Slot:102b}]}] at @s if block ~ ~-1 ~ minecraft:oak_planks if block ~1 ~-1 ~ minecraft:oak_planks if block ~-1 ~-1 ~ minecraft:oak_planks if blocks ~1 ~-1 ~ ~-1 ~-1 ~ ~-1 ~-1 ~1 all if blocks ~1 ~-1 ~ ~-1 ~-1 ~ ~-1 ~-1 ~-1 all run function elytren-abschussrampe:v1abflug

# Jeden Tick bekommen Spieler die bereits mit Elytren unterwegs sind ihren Wert um eins erhöht.
scoreboard players add @a[tag=EtiElyAb.1Abflug] PZElyAb.1Gleiten 1

# Wenn in der Nähe der Abschussrampe ein Abschussrampen-Rüstungsständer gedroppt wurde, wird die Entfernen-Funktion geladen.
execute at @e[type=minecraft:armor_stand,tag=EtiElyAb.1Bauwerk] as @e[distance=..4,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigElyAb.1Bauwerk:true} } } },sort=nearest,limit=1] run function elytren-abschussrampe:v1entfernen
