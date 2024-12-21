# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZTranPR.1Wert

# Der Stock wird entfernt.
clear @a minecraft:stick[minecraft:custom_data~{EigTranPR.1Alle:true}]

# Das eventuell noch vorhandene Etikett wird entfernt.
tag @a[tag=EtiTranPR.1Auswahl] remove EtiTranPR.1Auswahl

# Der Stock als Drop in der Welt sowie das Interaktionsobjekt werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigTranPR.1Alle:true}] run kill @s
kill @e[tag=EtiTranPR.1Alle]

# Der Chunk wird entladen.
forceload remove ~ ~
