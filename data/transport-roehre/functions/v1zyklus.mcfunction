# Bei Auswahl des magischen Stocks wird ein Etikett vergeben, damit man nach diesen prüfen kann.
execute as @a if items entity @s weapon.* *[minecraft:custom_data~{EigTranPR.1Roehre:true}] run tag @s add EtiTranPR.1Ausgewaehlt

# Wählt der Spieler den Stock gerade in diesen Moment aus, wird von ihm aus die Röhren-Funktion geladen.
execute as @a[tag=EtiTranPR.1Ausgewaehlt,tag=!EtiTranPR.1Auswahl] at @s run function transport-roehre:v1roehre

# Wenn der Spieler den Stock ausgewählt hat und dabei bereits das Interaktionsobjekt erzeugt hat (Der Wert eins steht dafür), so wird er auf dieses gesetzt, sofern er nicht bereits auf diesem sitzt.
execute as @a[tag=EtiTranPR.1Ausgewaehlt,scores={PZTranPR.1Wert=1}] at @s run ride @s mount @e[distance=..1,type=minecraft:interaction,tag=EtiTranPR.1Traeger,nbt=!{Passengers:[{}]},sort=nearest,limit=1]

# Von dem Interaktionsobjekt aus wird die Transport-Funktion geladen.
execute as @e[type=minecraft:interaction,tag=EtiTranPR.1Traeger] at @s run function transport-roehre:v1transport

# Wählt er den magischen Stock ab, so wird das Interaktionsobjekt entfernt und er bekommt den sanften-Fall-Effekt. Ebenso wird ihm dies mitgeteilt.
execute as @a[tag=!EtiTranPR.1Ausgewaehlt,tag=EtiTranPR.1Auswahl] on vehicle on passengers run tellraw @s ["Transport-Röhre.1:\n",{"text":"Röhre == ","color":"gray","bold":true},{"text":"falsch","color":"red","bold":true}]
execute as @a[tag=!EtiTranPR.1Ausgewaehlt,tag=EtiTranPR.1Auswahl] on vehicle on passengers run effect give @s minecraft:slow_falling 20 1 true
execute as @a[tag=!EtiTranPR.1Ausgewaehlt,tag=EtiTranPR.1Auswahl] on vehicle run kill @s[type=minecraft:interaction,tag=EtiTranPR.1Traeger]

# Um zu Erfassen ob der Spieler in einem Moment den Stock auswählt oder abwählt, erhält er dementsprechend das Etikett oder es wird entfernt.
tag @a[tag=EtiTranPR.1Ausgewaehlt,tag=!EtiTranPR.1Auswahl] add EtiTranPR.1Auswahl
tag @a[tag=!EtiTranPR.1Ausgewaehlt,tag=EtiTranPR.1Auswahl] remove EtiTranPR.1Auswahl

# Für das Prüfen im nächsten Tick wird es entfernt.
tag @a[tag=EtiTranPR.1Ausgewaehlt] remove EtiTranPR.1Ausgewaehlt
