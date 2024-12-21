# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZTranPR.1Wert dummy ["Transport-Röhre.1: ",{"text":"Werte der Variablen","bold":true}]

# Der Spieler erhält einen magischen Stock um durch die Röhre zu sausen.
give @a[distance=..15] minecraft:stick[minecraft:lore=['"Wähle den Stock aus"','"um in der Röhre"','"transportiert zu werden."'],minecraft:custom_name='{"text":"Röhre","color":"gold","bold":true}',minecraft:custom_data={EigTranPR.1Alle:true,EigTranPR.1Roehre:true},minecraft:enchantment_glint_override=true] 1

# Damit der Spieler von der Technik auch weiter weg sein kann.
forceload add ~ ~
