# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZLuftS.2Wert dummy ["Luftschiff.2: ",{text:"Wert der Variablen",bold:true}]

# Das Team für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMLuftS.2Pilot ["Luftschiff.2: ",{text:"Piloten",bold:true}]
team join TMLuftS.2Pilot @p[distance=..5,team=!TMLuftS.2Pilot]

# Der Luftschiff-Markierer wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiLuftS.2Alle","EtiLuftS.2Fahrzeug","EtiLuftS.2Luftschiff"],Rotation:[90.0f,0.0f],data:{EigLuftS.2Richtung:{text:"Westen",color:"gold",bold:true},EigLuftS.2Neigung:{text:"Geradeaus",color:"aqua",bold:true} } }

# Ein Markierer der die alte Position speichert, wird erzeugt.
execute at @n[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] run summon minecraft:marker ~ ~ ~ {Tags:["EtiLuftS.2Alle","EtiLuftS.2Fahrzeug","EtiLuftS.2AltePosition"],Rotation:[90.0f,0.0f]}

# Die Luftschiff-Funktion wird vom Markierer aus geladen und der Spieler wird direkt ins Luftschiff befördert.
execute as @n[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] at @s run function luftschiff:v2luftschiff
execute at @n[type=minecraft:marker,tag=EtiLuftS.2Luftschiff] run teleport @p[team=TMLuftS.2Pilot] ~ ~ ~

# Dem Piloten wird ein Holzschwert mit dem Namen Steuer gegeben. Damit lässt sich das Luftschiff fahren.
item replace entity @p[team=TMLuftS.2Pilot] weapon.mainhand with minecraft:wooden_sword[minecraft:lore=["Wähle das Steuer","aus, um das Luftschiff zu fahren"],minecraft:attribute_modifiers=[{amount:-1,operation:"add_value",slot:"mainhand",type:"minecraft:attack_damage",id:"luftschiff:v2steuer"}],minecraft:unbreakable={},minecraft:custom_name={text:"Steuer",color:"gold",bold:true},minecraft:tooltip_display={hidden_components:["minecraft:attribute_modifiers","minecraft:unbreakable"]},minecraft:custom_data={EigLuftS.2Alle:true,EigLuftS.2Steuer:true},minecraft:enchantment_glint_override=true]

# Eine Nachricht an den Piloten, damit dieser weiss was er machen muss um das Luftschiff zu fahren.
tellraw @p[team=TMLuftS.2Pilot] ["Luftschiff.2:\n",{text:"Wähle das Steuer aus und laufe in die gewünschte Richtung um das Luftschiff zu fahren.",bold:true}]

# Der Chunk wird aktiviert.
forceload add ~ ~
