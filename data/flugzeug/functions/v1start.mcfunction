# Das Auslöser-Punkte-Ziel wird erstellt.
scoreboard objectives add PZFlugz.1Wert trigger ["Flugzeug.1: ",{"text":"Auslöser für Nachrichten","bold":true}]

# Die Mannschaft für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMFlugz.1Pilot ["Flugzeug.1: ",{"text":"Piloten","bold":true}]
team join TMFlugz.1Pilot @p[distance=..5,team=!TMFlugz.1Pilot]

# Der Flugzeug-Rüstungsständer mit einem zweiten huckepack, wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiFlugz.1Alle","EtiFlugz.1Flugzeug"],data:{EigFlugz.1Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}',EigFlugz.1Aussenansicht:'{"text":"falsch","color":"red","bold":true}',EigFlugz.1Tempomat:'{"text":"falsch","color":"red","bold":true}'},Rotation:[90.0f,0.0f]}

execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiFlugz.1Alle","EtiFlugz.1AltePosition"],Rotation:[90.0f,0.0f]}

execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiFlugz.1Alle","EtiFlugz.1Sicht"],Rotation:[90.0f,0.0f]}

item replace entity @p[team=TMFlugz.1Pilot] weapon.mainhand with minecraft:wooden_sword{EigFlugz.1Alle:true,EigFlugz.1Steuer:true,Unbreakable:true,HideFlags:6,AttributeModifiers:[{AttributeName:"minecraft:generic.attack_damage",Amount:-1,Name:"Extraschaden",Operation:0,UUID:[I;0,0,0,1],Slot:"mainhand"}],Enchantments:[{id:-1}],display:{Name:'{"text":"Steuer","color":"gold","bold":true}',Lore:['"Wähle das Steuer"','"aus, um das Flugzeug zu fliegen"']} }

# Von der Flugzeug-Position aus, wird die Flugzeug-Funktion geladen.
execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] at @s run function flugzeug:v1flugzeug

execute at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run teleport @p[team=TMFlugz.1Pilot] ~ ~ ~

# Der Chunk wird aktiviert.
forceload add ~ ~
