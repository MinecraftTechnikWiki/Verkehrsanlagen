# Wenn der Spieler in der Luft die Elytren abnimmt, wird ihm das Etikett bereits jetzt entfernt, um in den nächsten Befehlen darauf zu reagieren.
tag @s[nbt=!{OnGround:true}] remove EtiElyAb.1Abflug 

# Wenn der Spieler normal auf den Boden angekommen ist, wird ihm eine Nachricht über der Schnellleiste ausgegeben. 
title @s[tag=EtiElyAb.1Abflug] actionbar ["",{"text":"Da du gelandet bist, wurden deine Elytren entfernt","color":"gold","bold":true}]

# Falls der Spieler mitten im Fall ist, wird ihm eine schlechte Nachricht ausgegeben.
title @s[tag=!EtiElyAb.1Abflug] actionbar ["",{"text":"Das war keine gute Idee! Du stürzt jetzt ab!","color":"red","bold":true}]

# Falls der Spieler die Elytren gedroppt hat, werden diese entfernt.
execute if entity @s[tag=!EtiElyAb.1Abflug] as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigElyAb.1Elytren:true}] run kill @s

# Damit der Spieler beim freien Fall nicht zu Schaden kommt, erhält er den sanften-Fall-Effekt.
effect give @s[tag=!EtiElyAb.1Abflug] minecraft:slow_falling 20 1 true

# Die Elytren wird entfernt.
clear @s minecraft:elytra[minecraft:custom_data~{EigElyAb.1Elytren:true}]

# Die Gleit-Zeit wird wieder auf null zurück gesetzt.
scoreboard players set @s PZElyAb.1Gleiten 0

# Der unendliche Resistenz-Effekt wird entfernt.
effect clear @s minecraft:resistance

# Das Etikett für den Flug wird entfernt.
tag @s remove EtiElyAb.1Abflug
