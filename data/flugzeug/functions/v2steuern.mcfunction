# Der Neigungswert wird gesetzt um später Daten abhängig davon in den Flugzeug-Markierer anzupassen.
execute if entity @s[x_rotation=-90..-30] run scoreboard players set VarFlugz.2Neigung PZFlugz.2Wert -1
execute if entity @s[x_rotation=-30..30] run scoreboard players set VarFlugz.2Neigung PZFlugz.2Wert 0
execute if entity @s[x_rotation=30..90] run scoreboard players set VarFlugz.2Neigung PZFlugz.2Wert 1

# Die X- und Z-Bewegung des Spielers wird ausgelesen und in die gleichnamigen Variablen gespeichert.
execute store result score VarFlugz.2X PZFlugz.2Wert run data get entity @s Motion[0] 1000
execute store result score VarFlugz.2Z PZFlugz.2Wert run data get entity @s Motion[2] 1000

# Die X- und Z-Bewegung hat einen Wert zwischen 0 bis 18, da eine Bewegung in den meisten Fällen sowohl X als auch Z betrifft, wird geprüft ob sie mindestens den Betrag von 10 erreicht haben, da immer nur eine der beiden Werte diesen Wert erreichen kann.  
execute if score VarFlugz.2X PZFlugz.2Wert matches 10.. run scoreboard players set VarFlugz.2Bewegung PZFlugz.2Wert 1
execute if score VarFlugz.2Z PZFlugz.2Wert matches 10.. run scoreboard players set VarFlugz.2Bewegung PZFlugz.2Wert 2
execute if score VarFlugz.2X PZFlugz.2Wert matches ..-10 run scoreboard players set VarFlugz.2Bewegung PZFlugz.2Wert 3
execute if score VarFlugz.2Z PZFlugz.2Wert matches ..-10 run scoreboard players set VarFlugz.2Bewegung PZFlugz.2Wert 4

# Für die vier Himmelsrichtungen werden Werte von 1 bis 4 vergeben: 1 Osten, 2 Süden, 3 Westen, 4 Norden
execute if entity @s[y_rotation=-135.0..-44.9] run scoreboard players set VarFlugz.2Richtung PZFlugz.2Wert 1
execute if entity @s[y_rotation=-45.0..44.9] run scoreboard players set VarFlugz.2Richtung PZFlugz.2Wert 2
execute if entity @s[y_rotation=45.0..134.9] run scoreboard players set VarFlugz.2Richtung PZFlugz.2Wert 3
execute if entity @s[y_rotation=135.0..-134.9] run scoreboard players set VarFlugz.2Richtung PZFlugz.2Wert 4

# Um zu errechnen ob der Spieler geradeaus 0, nach links 1 oder nach rechts -1 lenkt wird die Differenz der Richtung und der Bewegung des Spielers berechnet.
scoreboard players operation VarFlugz.2Differenz PZFlugz.2Wert = VarFlugz.2Richtung PZFlugz.2Wert
scoreboard players operation VarFlugz.2Differenz PZFlugz.2Wert -= VarFlugz.2Bewegung PZFlugz.2Wert
scoreboard players operation VarFlugz.2Differenz PZFlugz.2Wert %= KonstFlugz.2VIER PZFlugz.2Wert
execute if score VarFlugz.2Differenz PZFlugz.2Wert matches 3.. run scoreboard players remove VarFlugz.2Differenz PZFlugz.2Wert 4

# Von dem Flugzeug-Markierer der sich auf der neuen Position befindet, wird die Ausrichtungs-Funktion geladen.
execute if score #VarFlugz.2Tick PZFlugz.2Wert matches 1 as @e[distance=..2,type=minecraft:marker,tag=EtiFlugz.2Flugzeug,sort=nearest,limit=1] at @s run function flugzeug:v2ausrichtung
