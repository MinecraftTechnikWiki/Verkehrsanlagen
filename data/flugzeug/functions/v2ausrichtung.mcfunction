# abhängig der Neigung, bekommt der Flugzeug-Markierer einen der drei Werte in seinen Daten gespeichert.
execute if score VarFlugz.2Neigung PZFlugz.2Wert matches -1 run data modify entity @s data."EigFlugz.2Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
execute if score VarFlugz.2Neigung PZFlugz.2Wert matches 0 run data modify entity @s data."EigFlugz.2Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
execute if score VarFlugz.2Neigung PZFlugz.2Wert matches 1 run data modify entity @s data."EigFlugz.2Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

# Je nach dem in welche Richtung der Spieler schaut, wird der Flugzeug-Markierer neu ausgerichtet.
execute if score VarFlugz.2Richtung PZFlugz.2Wert matches 1 run teleport @s ~ ~ ~ 270 ~
execute if score VarFlugz.2Richtung PZFlugz.2Wert matches 2 run teleport @s ~ ~ ~ 0 ~
execute if score VarFlugz.2Richtung PZFlugz.2Wert matches 3 run teleport @s ~ ~ ~ 90 ~
execute if score VarFlugz.2Richtung PZFlugz.2Wert matches 4 run teleport @s ~ ~ ~ 180 ~

# Abhängig davon, welcher Differenz-Wert ausgerechnet wurde, bewegt sich das Flugzeug auch seitlich nach links oder rechts.
execute if score VarFlugz.2Differenz PZFlugz.2Wert matches 1 at @s run teleport @s ^1 ^ ^ ~ ~
execute if score VarFlugz.2Differenz PZFlugz.2Wert matches -1 at @s run teleport @s ^-1 ^ ^ ~ ~

# Abhängig in welche Richtung der ausgerichtete Flugzeug-Markierer schaut, bekommt er einen Richtungs-Wert in seinen daten gespeichert.
data modify entity @s[y_rotation=135..-135] data."EigFlugz.2Richtung" set value '{"bold":true,"color":"blue","text":"Norden"}'
data modify entity @s[y_rotation=-135..-45] data."EigFlugz.2Richtung" set value '{"bold":true,"color":"gold","text":"Osten"}'
data modify entity @s[y_rotation=-45..45] data."EigFlugz.2Richtung" set value '{"bold":true,"color":"blue","text":"Süden"}'
data modify entity @s[y_rotation=45..135] data."EigFlugz.2Richtung" set value '{"bold":true,"color":"gold","text":"Westen"}'

# Die Fliegen-Funktion wird von der aktualisierten Position aus geladen.
execute at @s run function flugzeug:v2fliegen
