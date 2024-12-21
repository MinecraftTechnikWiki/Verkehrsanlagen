# Der Wert des Piloten wird ausgelesen und in den Wert des Markierers gespeichert. Falls der Pilot nicht gefunden wurde, wird stattdessen der Wert null gespeichert.
execute store result score @s PZFlugz.1Wert run scoreboard players get @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=1..}] PZFlugz.1Wert

# Für die Aussenansicht kann der Spieler ebenfalls diese Option aktivieren oder deaktivieren. Der Spieler wird dabei in den Zuschauermodus versetzt oder wieder zurück in den Kreativmodus.
gamemode spectator @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=10}]
tag @s[tag=!EtiFlugz.1Aussenansicht,scores={PZFlugz.1Wert=10}] add EtiFlugz.1Aussenansicht
data modify entity @s[scores={PZFlugz.1Wert=10}] data."EigFlugz.1Aussenansicht" set value '{"bold":true,"color":"green","text":"wahr"}'
data modify entity @s[scores={PZFlugz.1Wert=11}] data."EigFlugz.1Aussenansicht" set value '{"bold":true,"color":"red","text":"falsch"}'
tag @s[tag=EtiFlugz.1Aussenansicht,scores={PZFlugz.1Wert=11}] remove EtiFlugz.1Aussenansicht
gamemode creative @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=11}]
title @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=11}] actionbar [""]
execute at @s[scores={PZFlugz.1Wert=11}] run teleport @p[distance=..32,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=11}] ~ ~ ~

# Von der Position des Flugzeug-Markierers erhält der Pilot die Erlaubnis den Auslöser wieder zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @p[distance=..1,team=TMFlugz.1Pilot] PZFlugz.1Wert
scoreboard players set @p[distance=..1,team=TMFlugz.1Pilot] PZFlugz.1Wert 0

# Hat der Spieler in der Chat-Nachricht die Richtung nach links oder rechts gewählt, wird der Flugzeug-Markierer entsprechend rotiert.
execute at @s[scores={PZFlugz.1Wert=2}] run teleport @s ~ ~ ~ ~90 0
execute at @s[scores={PZFlugz.1Wert=3}] run teleport @s ~ ~ ~ ~-90 0
execute at @s[scores={PZFlugz.1Wert=4}] run teleport @s ~ ~ ~ ~180 0

# Dem Flugzeug-Markierer wird die Richtungs-Liste gegeben, welche abhängig der Blickrichtung, richtig geordnet wird.
execute store success score @s[scores={PZFlugz.1Wert=0}] PZFlugz.1Wert unless data entity @s data."EigFlugz.1Richtung"[1]
data modify entity @s[scores={PZFlugz.1Wert=1..4}] data."EigFlugz.1Richtung" set value ['{"bold":true,"color":"gold","text":"Westen"}','{"bold":true,"color":"blue","text":"Norden"}','{"bold":true,"color":"gold","text":"Osten"}','{"bold":true,"color":"blue","text":"Süden"}']

data modify entity @s[scores={PZFlugz.1Wert=1..4},y_rotation=135..45] data."EigFlugz.1Richtung" append from entity @s data."EigFlugz.1Richtung"[0]
data remove entity @s[scores={PZFlugz.1Wert=1..4},y_rotation=135..45] data."EigFlugz.1Richtung"[0]

data modify entity @s[scores={PZFlugz.1Wert=1..4},y_rotation=-135..45] data."EigFlugz.1Richtung" append from entity @s data."EigFlugz.1Richtung"[0]
data remove entity @s[scores={PZFlugz.1Wert=1..4},y_rotation=-135..45] data."EigFlugz.1Richtung"[0]

data modify entity @s[scores={PZFlugz.1Wert=1..4},y_rotation=-45..45] data."EigFlugz.1Richtung" append from entity @s data."EigFlugz.1Richtung"[0]
data remove entity @s[scores={PZFlugz.1Wert=1..4},y_rotation=-45..45] data."EigFlugz.1Richtung"[0]

# Die Flugzeug-Funktion wird geladen, falls der Spieler das Flugzeug gedreht hat.
execute at @s[scores={PZFlugz.1Wert=2..4}] run function flugzeug:v1flugzeug

# Wenn der Spieler im Chat auf die Neiugung geklickt hat, wird der entsprechende Wert die Neigung einstellen.
data modify entity @s[scores={PZFlugz.1Wert=5}] data."EigFlugz.1Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
data modify entity @s[scores={PZFlugz.1Wert=6}] data."EigFlugz.1Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
data modify entity @s[scores={PZFlugz.1Wert=7}] data."EigFlugz.1Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

# Wenn der Spieler die Option des Tempomat angeklickt hat, so wird dieser entweder aktiviert oder deaktiviert.
data modify entity @s[scores={PZFlugz.1Wert=8}] data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"green","text":"wahr"}'
data modify entity @s[scores={PZFlugz.1Wert=9}] data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'

# Falls der Spieler auf die Fahren-Option geklickt hat, wird die Fliegen-Funktion geladen.
execute at @s[scores={PZFlugz.1Wert=12}] run function flugzeug:v1fliegen

# Von der Position des Flugzeug-Markierers wird nach einem Piloten gesucht und dieser darf nicht den Wert null besitzen, muss also den Auslöser betätigt haben. Dann erhält er im Chat alle Steuerungsoptionen des Flugzeuges.
execute unless entity @s[scores={PZFlugz.1Wert=12},nbt={data:{EigFlugz.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] run tellraw @p[distance=..1,team=TMFlugz.1Pilot] ["Flugzeug.1:\n",{"text":"richtung = ","bold":true},{"text":"drehen(","extra":[{"entity":"@s","nbt":"data.\"EigFlugz.1Richtung\"[1]","color":"gray","interpret":true},{"text":")"}],"color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für nach Rechts"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 2"} },"\n",{"text":"richtung = ","bold":true},{"text":"drehen(","extra":[{"entity":"@s","nbt":"data.\"EigFlugz.1Richtung\"[-1]","color":"gray","interpret":true},{"text":")"}],"color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für nach Links"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 3"} },"\n",{"text":"richtung = ","bold":true},{"text":"drehen(","extra":[{"entity":"@s","nbt":"data.\"EigFlugz.1Richtung\"[2]","color":"gray","interpret":true},{"text":")"}],"color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Drehung um 180°"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 4"} },"\n",{"text":"richtung == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Richtung\"[0]","interpret":true},"\n",{"text":"neigung = ","bold":true},{"text":"Oben","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Oben"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 5"} },"\n",{"text":"neigung = ","bold":true},{"text":"Geradeaus","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Geradeaus"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 6"} },"\n",{"text":"neigung = ","bold":true},{"text":"Unten","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Unten"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 7"} },"\n",{"text":"neigung == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Neigung\"","interpret":true},"\n",{"text":"tempomat (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für aktiven Tempomat"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 8"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für inaktiven Tempomat"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 9"} },{"text":") == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Tempomat\"","interpret":true},"\n",{"text":"außenansicht (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für die Außenansicht"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 10"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für die Innenansicht"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 11"} },{"text":") == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Aussenansicht\"","interpret":true},"\n",{"text":"solange(tempomat)","color":"gray","bold":true}," ",{"text":"fliegen(richtung,neigung)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Flugzeug fliegen"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 12"} } ]
