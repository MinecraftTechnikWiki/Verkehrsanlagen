# Das Auslöser- und Schleich-Punkte-Ziel wird erstellt.
scoreboard objectives add PZFlugz.1Wert trigger ["Flugzeug.1: ",{"text":"Auslöser für Nachrichten","bold":true}]
scoreboard objectives add PZFlugz.1Shift minecraft.custom:minecraft.sneak_time ["Flugzeug.1: ",{"text":"Schleich-Zeit","bold":true}]

# Die Mannschaft für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMFlugz.1Pilot ["Flugzeug.1: ",{"text":"Piloten","bold":true}]
team join TMFlugz.1Pilot @p[distance=..5,team=!TMFlugz.1Pilot]

# Der Flugzeug-Markierer wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiFlugz.1Alle","EtiFlugz.1Flugzeug"],data:{EigFlugz.1Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}',EigFlugz.1Aussenansicht:'{"text":"falsch","color":"red","bold":true}',EigFlugz.1Tempomat:'{"text":"falsch","color":"red","bold":true}'},Rotation:[90.0f,0.0f]}

# Es wird ein Markierer erzeugt, der die alte Position des Flugzeugs speichert.
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiFlugz.1Alle","EtiFlugz.1AltePosition"],Rotation:[90.0f,0.0f]}

# Es wird ein Markierer erzeugt, der für die dritte-Person-Ansciht benutzt wird. Er speichert die Rotation dieser Ansicht.
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiFlugz.1Alle","EtiFlugz.1Sicht"],Rotation:[90.0f,0.0f]}

# Von der Flugzeug-Position aus, wird die Flugzeug-Funktion geladen. Anschließend wird der Pilot in das Flugzeug teleportiert.
execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] at @s run function flugzeug:v1flugzeug
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run teleport @p[team=TMFlugz.1Pilot] ~ ~ ~

# Dem Piloten wird ein Holzschwert das als Steuer fungiert gegeben.
item replace entity @p[team=TMFlugz.1Pilot] weapon.mainhand with minecraft:wooden_sword[minecraft:lore=['"Wähle das Steuer"','"aus, um das Flugzeug zu fliegen"'],minecraft:attribute_modifiers={modifiers:[{amount:-1,name:"Extraschaden",operation:"add_value",slot:"mainhand",type:"minecraft:generic.attack_damage",uuid:[I;0,0,0,1]}],show_in_tooltip:false},minecraft:unbreakable={show_in_tooltip:false},minecraft:custom_name='{"text":"Steuer","color":"gold","bold":true}',minecraft:custom_data={EigFlugz.1Alle:true,EigFlugz.1Steuer:true},minecraft:enchantment_glint_override=true]

# Der Chunk wird aktiviert.
forceload add ~ ~
