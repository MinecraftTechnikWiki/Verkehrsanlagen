# Das Punkte-Ziel für das Speichern der Werte wird erzeugt.
scoreboard objectives add PZFlugz.2Wert dummy ["Flugzeug.2: ",{"text":"Wert der Variablen","bold":true}]

# Konstante wird gesetzt.
scoreboard players set KonstFlugz.2VIER PZFlugz.2Wert 4

# Das Team für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt.
team add TMFlugz.2Pilot ["Flugzeug.2: ",{"text":"Piloten","bold":true}]
team join TMFlugz.2Pilot @p[distance=..5,team=!TMFlugz.2Pilot]

# Der Flugzeug-Markierer wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiFlugz.2Alle","EtiFlugz.2Flugzeug"],Rotation:[90.0f,0.0f],data:{EigFlugz.2Richtung:'{"text":"Westen","color":"gold","bold":true}',EigFlugz.2Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}'} }

# Es wird ein Markierer erzeugt, der die alte Position des Flugzeugs speichert.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiFlugz.2Alle","EtiFlugz.2AltePosition"],Rotation:[90.0f,0.0f]}

# Es wird ein Markierer erzeugt, der für die dritte-Person-Ansciht benutzt wird. Er speichert die Rotation dieser Ansicht.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["EtiFlugz.2Alle","EtiFlugz.2Sicht"],Rotation:[90.0f,0.0f]}

# Einen Block unter dem Flugzeug-Markierer wird ein Eichenholzbrett platziert, damit der Spieler bei der Teleportation auf festen Untegrund steht.
execute as @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] at @s run function flugzeug:v2flugzeug
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] run teleport @p[team=TMFlugz.2Pilot] ^ ^ ^7

# Ein Rüstungsständer mit Lore wird erzeugt, in die der Spieler steigen kann um die Aussenansicht zu nutzen.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] run summon minecraft:armor_stand ^ ^ ^8 {Marker:true,Invisible:true,NoGravity:true,Invulnerable:true,Tags:["EtiFlugz.2Alle","EtiFlugz.2Halter"],Passengers:[{id:"minecraft:minecart",NoGravity:true,Invulnerable:true,Tags:["EtiFlugz.2Alle","EtiFlugz.2Sitz"]},{id:"minecraft:interaction",width:0.2f,height:1.5f,Tags:["EtiFlugz.2Alle","EtiFlugz.2Klick"]}]}

# Dem Piloten wird ein Holzschwert das als Steuer fungiert gegeben.
give @p[team=TMFlugz.2Pilot] minecraft:wooden_sword[minecraft:lore=['"Wähle das Steuer"','"aus, um das Flugzeug zu fliegen"'],minecraft:attribute_modifiers={modifiers:[{amount:-1,name:"Extraschaden",operation:"add_value",slot:"mainhand",type:"minecraft:generic.attack_damage",uuid:[I;0,0,0,1]}],show_in_tooltip:false},minecraft:unbreakable={show_in_tooltip:false},minecraft:custom_name='{"text":"Steuer","color":"gold","bold":true}',minecraft:custom_data={EigFlugz.2Alle:true,EigFlugz.2Steuer:true},minecraft:enchantment_glint_override=true]

# Eine Nachricht an den Piloten, damit dieser weis was er machen muss um das Flugzeug zu fahren.
tellraw @p[team=TMFlugz.2Pilot] ["Flugzeug.2:\n",{"text":"Steige in die Lore ein und wähle das Steuer aus. Die Blickrichtung gibt vor in welche Richtung das Flugzeug fliegen soll. Mit den Tasten W, A, S und D kann das Flugzeug seitlich bewegt werden. Für die Außen-Ansicht muss man mit dem Holzschwert während man sitzt einen Linkslick durchführen, ein zweiter Linksklickt lässt den Spieler wieder im Cockpit sein.","bold":true}]

# Der Chunk wird aktiviert.
forceload add ~ ~
