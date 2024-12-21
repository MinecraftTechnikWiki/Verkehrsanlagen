# Das Punkte-Ziel für die Zeit in der Luft wird erstellt.
scoreboard objectives add PZElyAb.1Gleiten dummy ["Elytren-Abschussrampe.1: ",{"text":"Gleiten","bold":true}]

# Spielern im Umkreis von 15 Metern erhalten 16 Rüstungsständer mit denen man die Abschussrampe platzieren kann.
give @a[distance=..15] minecraft:armor_stand[minecraft:entity_data={Invisible:true,Marker:true,NoGravity:true,Tags:["EtiElyAb.1Alle","EtiElyAb.1Bauwerk"],id:"minecraft:armor_stand"},minecraft:lore=['"Platziere den Rüstungsständer"','"um eine Abschussrampe"','"zu errichten."','"Wirf den Rüstungsständer"','"auf eine Abschussrampe"','"um sie wieder abzubauen"'],minecraft:custom_name='{"text":"Elytren-Abschussrampe","color":"gold","bold":true}',minecraft:custom_data={EigElyAb.1Alle:true,EigElyAb.1Bauwerk:true}] 16

# Der Chunk wird dauerhaft geladen.
forceload add ~ ~
