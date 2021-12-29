# Wenn der Spieler das Schwert ausgewählt hat, erhält er zur Erkennung ein Etikett.
tag @a[team=TMFlugz.1Pilot,nbt={SelectedItem:{tag:{EigFlugz.1Steuer:true} } }] add EtiFlugz.1Ausgewaehlt

# Wenn sich in der Nähe des Luftschiffs-Markierers kein Spieler aufhält der das Schwert ausgewählt hat, wird, falls der Tempomat aktiv ist, dieser deaktiviert, in dem die NBT-Eigenschaft geändert wird.
execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug] at @s unless entity @p[distance=..32,team=TMFlugz.1Pilot,tag=EtiFlugz.1Ausgewaehlt] run data modify entity @s[nbt={data:{EigFlugz.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} }] data."EigFlugz.1Tempomat" set value '{"bold":true,"color":"red","text":"falsch"}'

scoreboard players set @a[tag=EtiFlugz.1Ausgewaehlt,tag=!EtiFlugz.1Auswahl] PZFlugz.1Wert -99

# Spieler die das Etikett besitzen laden von sich aus die Auslöser-Funktion.
execute as @a[tag=EtiFlugz.1Ausgewaehlt] unless entity @s[scores={PZFlugz.1Wert=0}] at @s as @e[distance=..32,type=minecraft:marker,tag=EtiFlugz.1Flugzeug,sort=nearest,limit=1] run function flugzeug:v1ausloeser

# Um zu erfassen ob der Spieler gerade das Schwert ausgewählt hat oder ihn nicht mehr auswählt, wird ihm ein Etikett gegeben oder entfernt.
tag @a[tag=EtiFlugz.1Ausgewaehlt,tag=!EtiFlugz.1Auswahl] add EtiFlugz.1Auswahl
tag @a[tag=!EtiFlugz.1Ausgewaehlt,tag=EtiFlugz.1Auswahl] remove EtiFlugz.1Auswahl

# Wenn der Tempomat eingeschaltet wurde, so wird dem dazugehörigen Rüstungsständer ein Wert jeden Tick erhöht und beim Wert vier wieder auf null gesetzt. Wenn der Wert genau eins ist, wird dem Spieler der Wert zwölf gegeben, damit das Flugzeug in die entsprechende Richtung automatisch fliegt.
scoreboard players add VarFlugz.1Tick PZFlugz.1Wert 1
execute if score VarFlugz.1Tick PZFlugz.1Wert matches 2.. at @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,nbt={data:{EigFlugz.1Tempomat:'{"bold":true,"color":"green","text":"wahr"}'} },sort=nearest,limit=1] run scoreboard players set @p[distance=..32,tag=EtiFlugz.1Ausgewaehlt,team=TMFlugz.1Pilot] PZFlugz.1Wert 12
execute if score VarFlugz.1Tick PZFlugz.1Wert matches 2.. run scoreboard players set VarFlugz.1Tick PZFlugz.1Wert 0

execute as @e[type=minecraft:marker,tag=EtiFlugz.1Flugzeug,tag=EtiFlugz.1Aussenansicht,sort=nearest,limit=1] at @s run function flugzeug:v1dritte_ansicht

# Das Etikett wird wieder entfernt.
tag @a[tag=EtiFlugz.1Ausgewaehlt] remove EtiFlugz.1Ausgewaehlt
