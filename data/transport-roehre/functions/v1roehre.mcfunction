# Von der Position des Spielers aus, wird gezählt wie viele Falltüren um ihm herum befinden.
execute store result score @s PZTranPR.1Wert run clone ~-1 ~ ~-1 ~1 ~2 ~1 ~-1 ~ ~-1 filtered minecraft:oak_trapdoor force

# Eine Meldung wird ausgegeben, ob die Anzahl reicht oder nicht reicht.
tellraw @s[scores={PZTranPR.1Wert=0..8}] ["Transport-Röhre.1:\n",{"text":"Kabine == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]
tellraw @s[scores={PZTranPR.1Wert=9..}] ["Transport-Röhre.1:\n",{"text":"Kabine == ","color":"gray","bold":true},{"text":"wahr","color":"green","bold":true}]

# Wenn die Anzahl reicht, wird ein Interaktionsobjekt erzeugt, auf das der Spieler reiten wird. Er bekommt dann auch den Wert eins zugewiesen.
execute store success score @s[scores={PZTranPR.1Wert=9..}] PZTranPR.1Wert align xyz run summon minecraft:interaction ~0.5 ~ ~0.5 {Tags:["EtiTranPR.1Alle","EtiTranPR.1Traeger"],Rotation:[0.0f,-90.0f]}
