# Punkte-Ziele für das Droppen von Holzschwertern und Leinen werden erstellt.
scoreboard objectives add PZLuftS.3Steuer minecraft.dropped:minecraft.wooden_sword ["Luftschiff.3: ",{"text":"Klicken um zu fahren","bold":true}]
scoreboard objectives add PZLuftS.3Leine minecraft.dropped:minecraft.lead ["Luftschiff.3: ",{"text":"Leine droppen um anzudocken","bold":true}]

# Eine Mannschaft für Piloten wird erstellt.
team add TMLuftS.3Pilot ["Luftschiff.3: ",{"text":"Piloten","bold":true}]

# Der nächstgelegene Spieler wird in den Überlebensmodus gesetzt.
gamemode survival @a[distance=..15,gamemode=!survival]

# Dem nächstgelegenen Spieler werden ein Rüstungsständer, eine Leine und 64 Kohle ins Inventar gegeben.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Marker:true,NoGravity:true,Tags:["EtiLuftS.3Alle","EtiLuftS.3Andockplatz","EtiLuftS.3Bauwerk"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Landeplattform für"','"Luftschiffe zu erstellen"'],minecraft:custom_name='{"text":"Andockplatz","bold":true}',minecraft:custom_data={EigLuftS.3Alle:true}]
give @a[distance=..15] minecraft:lead[minecraft:lore=['"Wirf die Leine mit Q um"','"zum Luftschiff oder"','"Andockplatz zu gelangen"'],minecraft:custom_data={EigLuftS.3Alle:true}] 1
give @a[distance=..15] minecraft:coal[minecraft:custom_data={EigLuftS.3Alle:true}] 64

# Der Chunk wird aktiviert.
forceload add ~ ~
