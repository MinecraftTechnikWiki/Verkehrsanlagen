# Das Auslöser-Punkte-Ziel wird erstellt.
scoreboard objectives add PZLuftS.1Wert trigger ["Luftschiff.1: ",{"text":"Auslöser für Nachrichten","bold":true}]

# Das Team für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMLuftS.1Pilot ["Luftschiff.1: ",{"text":"Piloten","bold":true}]
team join TMLuftS.1Pilot @p[distance=..5,team=!TMLuftS.1Pilot]

# Der Luftschiff-Markierer wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiLuftS.1Alle","EtiLuftS.1Luftschiff"],Rotation:[90.0f,0.0f],data:{EigLuftS.1Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}',EigLuftS.1Tempomat:'{"text":"falsch","color":"red","bold":true}'} }

execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiLuftS.1Alle","EtiLuftS.1AltePosition"],Rotation:[90.0f,0.0f]}

item replace entity @p[team=TMLuftS.1Pilot] weapon.mainhand with minecraft:wooden_sword{EigLuftS.1Alle:true,EigLuftS.1Steuer:true,Unbreakable:true,HideFlags:6,AttributeModifiers:[{AttributeName:"minecraft:generic.attack_damage",Amount:-1,Name:"Extraschaden",Operation:0,UUID:[I;0,0,0,1],Slot:"mainhand"}],Enchantments:[{id:-1}],display:{Name:'{"text":"Steuer","color":"gold","bold":true}',Lore:['"Wähle das Steuer"','"aus, um das Luftschiff zu fahren"'] } }

execute as @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] at @s run function luftschiff:v1luftschiff

# Einen Block unter dem Luftschiff-Rüstungsständer wird ein Eichenholzbrett platziert, damit der Spieler bei der Teleportation auf festen Untegrund steht.
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] run teleport @p[team=TMLuftS.1Pilot] ^ ^ ^1

# Der Chunk wird aktiviert.
forceload add ~ ~
