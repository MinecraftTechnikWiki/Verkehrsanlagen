# Das Punkte-Ziel wird erstellt.
scoreboard objectives add PZTranPR.1Wert dummy ["Transport-Röhre.1: ",{"text":"Werte der Variablen","bold":true}]

# Der Spieler erhält einen magischen Stock um durch die Röhre zu sausen.
give @a[distance=..15] minecraft:stick{EigTranPR.1Alle:true,EigTranPR.1Roehre:true,display:{Name:'{"text":"Röhre","color":"gold","bold":true}',Lore:['"Wähle den Stock aus"','"um in der Röhre"','"transportiert zu werden."']},Enchantments:[{id:-1}] } 1

# Damit der Spieler von der Technik auch weiter weg sein kann.
forceload add ~ ~
