# Das Auslöser-Punkte-Ziel wird erstellt.
scoreboard objectives add PZLuftS.1Wert trigger ["Luftschiff.1: ",{"text":"Auslöser für Nachrichten","bold":true}]

# Das Team für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMLuftS.1Pilot ["Luftschiff.1: ",{"text":"Piloten","bold":true}]
team join TMLuftS.1Pilot @p[distance=..5,team=!TMLuftS.1Pilot]

# Der Luftschiff-Markierer wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiLuftS.1Alle","EtiLuftS.1Luftschiff"],Rotation:[90.0f,0.0f],data:{EigLuftS.1Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}',EigLuftS.1Tempomat:'{"text":"falsch","color":"red","bold":true}'} }

# Ein Markierer der die alte Position speichert, wird erzeugt.
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiLuftS.1Alle","EtiLuftS.1AltePosition"],Rotation:[90.0f,0.0f]}

# Die Luftschiff-Funktion wird vom Markierer aus geladen und der Spieler wird direkt ins Luftschiff befördert.
execute as @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] at @s run function luftschiff:v1luftschiff
execute at @e[type=minecraft:marker,tag=EtiLuftS.1Luftschiff,sort=nearest,limit=1] run teleport @p[team=TMLuftS.1Pilot] ^ ^ ^1

# dem Piloten wird ein Holzschwert gegeben, mit dem er das Luftschiff steuern kann.
item replace entity @p[team=TMLuftS.1Pilot] weapon.mainhand with minecraft:wooden_sword[minecraft:lore=['"Wähle das Steuer"','"aus, um das Luftschiff zu fahren"'],minecraft:attribute_modifiers={modifiers:[{amount:-1,name:"Extraschaden",operation:"add_value",slot:"mainhand",type:"minecraft:generic.attack_damage",uuid:[I;0,0,0,1]}],show_in_tooltip:false},minecraft:unbreakable={show_in_tooltip:false},minecraft:custom_name='{"text":"Steuer","color":"gold","bold":true}',minecraft:custom_data={EigLuftS.1Alle:true,EigLuftS.1Steuer:true},minecraft:enchantment_glint_override=true]

# Der Chunk wird aktiviert.
forceload add ~ ~
