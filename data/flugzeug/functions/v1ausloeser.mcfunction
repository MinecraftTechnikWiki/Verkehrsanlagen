# Der Wert des Piloten wird ausgelesen und in den Wert des Markierers gespeichert. Falls der Pilot nicht gefunden wurde, wird stattdessen der Wert null gespeichert.
execute store result score @s PZFlugz.1Wert run scoreboard players get @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=1..}] PZFlugz.1Wert

# Wenn der Spieler den Chat angeklickt hat und dabei für der Auslöser den Wert eins bis vier hat, wird damit die entsprechende Richtung eingestellt.
data merge entity @s[scores={PZFlugz.1Wert=1}] {data:{EigFlugz.1Richtung:'{"bold":true,"color":"blue","text":"Norden"}'},Rotation:[180.0f,0.0f]}
data merge entity @s[scores={PZFlugz.1Wert=2}] {data:{EigFlugz.1Richtung:'{"bold":true,"color":"gold","text":"Osten"}'},Rotation:[270.0f,0.0f]}
data merge entity @s[scores={PZFlugz.1Wert=3}] {data:{EigFlugz.1Richtung:'{"bold":true,"color":"blue","text":"Süden"}'},Rotation:[0.0f,0.0f]}
data merge entity @s[scores={PZFlugz.1Wert=4}] {data:{EigFlugz.1Richtung:'{"bold":true,"color":"gold","text":"Westen"}'},Rotation:[90.0f,0.0f]}

# Wenn der Spieler im Chat auf die Neiugung geklickt hat, wird der entsprechende Wert die Neigung einstellen.
data modify entity @s[scores={PZFlugz.1Wert=5}] data."EigFlugz.1Neigung" set value '{"bold":true,"color":"green","text":"Oben"}'
data modify entity @s[scores={PZFlugz.1Wert=6}] data."EigFlugz.1Neigung" set value '{"bold":true,"color":"aqua","text":"Geradeaus"}'
data modify entity @s[scores={PZFlugz.1Wert=7}] data."EigFlugz.1Neigung" set value '{"bold":true,"color":"red","text":"Unten"}'

# Wenn der Spieler die Option des Tempomat angeklickt hat, so wird dieser entweder aktiviert oder deaktiviert.
data modify entity @s[scores={PZFlugz.1Wert=8}] data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"green","text":"wahr"}'
data modify entity @s[scores={PZFlugz.1Wert=9}] data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'

# Für die Aussenansicht kann der Spieler ebenfalls diese Option aktivieren oder deaktivieren. Der Spieler wird dabei in den Zuschauermodus versetzt oder wieder zurück in den Kreativmodus.
gamemode spectator @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=10}]
tag @s[tag=!EtiFlugz.1Aussenansicht,scores={PZFlugz.1Wert=10}] add EtiFlugz.1Aussenansicht
data modify entity @s[scores={PZFlugz.1Wert=10}] data."EigFlugz.1Aussenansicht" set value '{"bold":true,"color":"green","text":"wahr"}'
data modify entity @s[scores={PZFlugz.1Wert=11}] data."EigFlugz.1Aussenansicht" set value '{"bold":true,"color":"red","text":"falsch"}'
tag @s[tag=EtiFlugz.1Aussenansicht,scores={PZFlugz.1Wert=11}] remove EtiFlugz.1Aussenansicht
gamemode creative @p[distance=..1,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=11}]
execute at @s[scores={PZFlugz.1Wert=11}] run teleport @p[distance=..32,team=TMFlugz.1Pilot,scores={PZFlugz.1Wert=11}] ~ ~ ~

# Falls der Spieler auf die Fahren-Option geklickt hat, wird die Flugzeug-Funktion geladen
execute at @s[scores={PZFlugz.1Wert=12}] if block ~ ~-10 ~ minecraft:air if block ^ ^ ^10 minecraft:air run function flugzeug:v1flugzeug

# Falls der Tempomat aktiv ist, soll der Spieler keine Nachrichten erhalten. Allerdings, soll er die Nachricht bekommen wenn er ihn deaktiviert.
execute if entity @s[scores={PZFlugz.1Wert=12},nbt={data:{EigFlugz.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] run tag @p[distance=..32,team=TMFlugz.1Pilot] add EtiFlugz.1KeineNachricht

# Von der Position des Flugzeug-Rüstungsständers wird nach einem Piloten gesucht und dieser darf nicht den Wert null besitzen, muss also den Auslöser betätigt haben. Dann erhält er im Chat alle Steuerungsoptionen des Flugzeuges.
tellraw @p[distance=..32,team=TMFlugz.1Pilot,tag=!EtiFlugz.1KeineNachricht] ["Flugzeug.1:\n",{"text":"richtung = ","bold":true},{"text":"Norden","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Norden"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 1"} },"\n",{"text":"richtung = ","bold":true},{"text":"Osten","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Osten"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 2"} },"\n",{"text":"richtung = ","bold":true},{"text":"Süden","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Süden"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 3"} },"\n",{"text":"richtung = ","bold":true},{"text":"Westen","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Westen"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 4"} },"\n",{"text":"richtung == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Richtung\"","interpret":true},"\n",{"text":"neigung = ","bold":true},{"text":"Oben","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Oben"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 5"} },"\n",{"text":"neigung = ","bold":true},{"text":"Geradeaus","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Geradeaus"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 6"} },"\n",{"text":"neigung = ","bold":true},{"text":"Unten","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Unten"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 7"} },"\n",{"text":"neigung == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Neigung\"","interpret":true},"\n",{"text":"tempomat (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für aktiven Tempomat"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 8"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für inaktiven Tempomat"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 9"} },{"text":") == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Tempomat\"","interpret":true},"\n",{"text":"außenansicht (","bold":true},{"text":"=wahr","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für die Außenansicht"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 10"} },{"text":",","bold":true},{"text":"=falsch","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für die Innenansicht"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 11"} },{"text":") == ","bold":true},{"entity":"@s","nbt":"data.\"EigFlugz.1Aussenansicht\"","interpret":true},"\n",{"text":"fliegen(richtung,neigung)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Flugzeug fliegen"} },"clickEvent":{"action":"run_command","value":"/trigger PZFlugz.1Wert set 12"} } ]

# Von der Position des Flugzeug-Rüstungsständers erhält der Pilot die Erlaubnis den Auslöser wieder zu betätigen und sein Wert wird wieder auf null gesetzt.
scoreboard players enable @p[distance=..32,team=TMFlugz.1Pilot] PZFlugz.1Wert
scoreboard players set @p[distance=..32,team=TMFlugz.1Pilot] PZFlugz.1Wert 0

# Das Etikett für die Nachrichten-Unterdrückung wird wieder entfernt.
tag @p[distance=..32,tag=EtiFlugz.1KeineNachricht] remove EtiFlugz.1KeineNachricht
