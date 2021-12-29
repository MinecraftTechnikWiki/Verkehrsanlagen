# Das Team für Piloten wird erstellt und der nächstgelegene Spieler wird in dieses gesteckt. Das Team sorgt außerdem dafür dass die Mitglieder nicht kollidieren.
team add TMFlugz.2Pilot ["Flugzeug.2: ",{"text":"Piloten","bold":true}]
team modify TMFlugz.2Pilot collisionRule never
team join TMFlugz.2Pilot @p[distance=..5,team=!TMFlugz.2Pilot]

# Der Flugzeug-Markierer mit einem zweiten huckepack, wird 25 Meter über der Befehlsquelle erzeugt.
summon minecraft:marker ~ ~25.5 ~ {Tags:["EtiFlugz.2Alle","EtiFlugz.2Flugzeug"],Rotation:[90.0f,0.0f],data:{EigFlugz.2Richtung:'{"text":"Westen","color":"gold","bold":true}',EigFlugz.2Neigung:'{"text":"Geradeaus","color":"aqua","bold":true}'} }

# Einen Block unter dem Flugzeug-Rüstungsständer wird ein Eichenholzbrett platziert, damit der Spieler bei der Teleportation auf festen Untegrund steht.
execute as @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] at @s run function flugzeug:v2flugzeug

execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] run teleport @p[team=TMFlugz.2Pilot] ~ ~ ~

# Ein Rüstungsständer mit Lore wird erzeugt, in die der Spieler steigen kann um die Aussenansicht zu nutzen.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] run summon minecraft:armor_stand ~ ~ ~ {Marker:true,Invisible:true,NoGravity:true,Marker:true,Invulnerable:true,Tags:["EtiFlugz.2Alle","EtiFlugz.2Halter"],Passengers:[{id:"minecraft:minecart",NoGravity:true,Invulnerable:true,Tags:["EtiFlugz.2Alle","EtiFlugz.2Sitz"]}]}

# Ein Dorfbewohner wird erzeugt, der als Copilot fungiert. Immer wenn der Spieler in der Aussenansicht sich gerade befindet, lenkt er den Copiloten um so das Flugzeug zu lenken.
execute at @e[type=minecraft:marker,tag=EtiFlugz.2Flugzeug] run summon minecraft:villager ~ ~ ~ {Silent:true,Invulnerable:true,NoGravity:true,PersistenceRequired:true,CustomName:'{"text":"Copilot","bold":true}',Team:"TMFlugz.2Pilot",Tags:["EtiFlugz.2Alle","EtiFlugz.2Pilot"],Offers:{Recipes:[]},ActiveEffects:[{Id:2b,Amplifier:100b,Ambient:false,ShowParticles:false,Duration:2147483647},{Id:14b,Amplifier:0b,Ambient:false,ShowParticles:false,Duration:2147483647}],Attributes:[{Name:"minecraft:generic.knockback_resistance",Base:"1f"},{Name:"minecraft:generic.movement_speed",Base:"0f"}]}

# Dem Piloten wird ein Holzschwert mit dem Namen Steuerkreuz gegeben. Damit lässt sich das Flugzeug steuern. Der Spieler bekommt außerdem ein Etikett, das dafür sorgt dass er im nächsten Tick das Flugzeug erstellt.
give @p[team=TMFlugz.2Pilot] minecraft:wooden_sword{EigFlugz.2Alle:true,EigFlugz.2Steuer:true,AttributeModifiers:[{AttributeName:"minecraft:generic.attack_damage",Amount:-1,Name:"Extraschaden",Operation:0,UUID:[I;0,0,0,1],Slot:"mainhand"}],Unbreakable:true,Enchantments:[{id:-1}],HideFlags:6,display:{Name:'{"text":"Steuerkreuz","color":"gold","bold":true}',Lore:['"Wähle das Steuerkreuz"','"aus, um das Flugzeug zu fliegen"']} }

# Eine Nachricht an den Piloten, damit dieser weiss was er machen muss um das Flugzeug zu fahren.
tellraw @p[team=TMFlugz.2Pilot] ["Flugzeug.2:\n",{"text":"Wähle das Steuerkreuz aus und laufe in die gewünschte Richtung um das Flugzeug zu fliegen. Klicke auf die Lore, um das Flugzeug von außen zu betrachten. Man kann das Flugzeug auch während man in der Lore ist steuern. Wenn man die Lore verlässt befindet man sich wieder im Flugzeug.","bold":true}]

# Der Chunk wird aktiviert.
forceload add ~ ~
