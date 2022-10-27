# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZLuftS.2Wert dummy ["Luftschiff.2: ",{"text":"Wert der Variablen","bold":true}]

# Das Team für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMLuftS.2Pilot ["Luftschiff.2: ",{"text":"Piloten","bold":true}]
team join TMLuftS.2Pilot @p[distance=..5,team=!TMLuftS.2Pilot]

# Der Luftschiff-Rüstungsständer wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiLuftS.2Alle","EtiLuftS.2Fahrzeug","EtiLuftS.2Luftschiff"],Rotation:[90.0f,0.0f],data:{EigLuftS.2Richtung:'{"text":"Westen","color":"gold","bold":true}',EigLuftS.2Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}'} }

execute at @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiLuftS.2Alle","EtiLuftS.2Fahrzeug","EtiLuftS.2AltePosition"],Rotation:[90.0f,0.0f]}

# Dem Piloten wird ein Holzschwert mit dem Namen Steuer gegeben. Damit lässt sich das Luftschiff fahren.
item replace entity @p[team=TMLuftS.2Pilot] weapon.mainhand with minecraft:wooden_sword{EigLuftS.2Alle:true,EigLuftS.2Steuer:true,Unbreakable:true,HideFlags:6,AttributeModifiers:[{AttributeName:"minecraft:generic.attack_damage",Amount:-1,Name:"Extraschaden",Operation:0,UUID:[I;0,0,0,1],Slot:"mainhand"}],Enchantments:[{id:-1}],display:{Name:'{"text":"Steuer","color":"gold","bold":true}',Lore:['"Wähle das Steuer"','"aus, um das Luftschiff zu fahren"'] } }

execute as @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff,sort=nearest,limit=1] at @s run function luftschiff:v2luftschiff

# Einen Block unter dem Luftschiff-Markierer wird ein Eichenholzbrett platziert, damit der Spieler bei der Teleportation auf festen Untegrund steht.
execute at @e[type=minecraft:marker,tag=EtiLuftS.2Luftschiff,sort=nearest,limit=1] run teleport @p[team=TMLuftS.2Pilot] ~ ~ ~

# Eine Nachricht an den Piloten, damit dieser weiss was er machen muss um das Luftschiff zu fahren.
tellraw @p[team=TMLuftS.2Pilot] ["Luftschiff.2: ",{"text":"Wähle das Steuer aus und laufe in die gewünschte Richtung um das Luftschiff zu fahren.","bold":true}]

# Der Chunk wird aktiviert.
forceload add ~ ~
