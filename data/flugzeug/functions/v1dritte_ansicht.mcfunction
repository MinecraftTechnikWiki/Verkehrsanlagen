# Wenn die Außenansicht aktivert wurde, so wird der Aussenansichts-Markierer von der Rotation her so teleportiert, dass er die gleiche Ausrichtung besitzt wie der Spieler. Anschließend wird von dem Markierer aus 20 Meter hinter ihm der Spieler teleportiert, sodass der Spieler eine dritte-Person-Ansicht für das Flugzeug erhält.
execute rotated as @p[distance=..32,tag=EtiFlugz.1Ausgewaehlt,team=TMFlugz.1Pilot] run teleport @e[type=minecraft:marker,tag=EtiFlugz.1Sicht,sort=nearest,limit=1] ~ ~ ~ ~ ~
execute at @e[type=minecraft:marker,tag=EtiFlugz.1Sicht,sort=nearest,limit=1] run teleport @p[distance=..32,tag=EtiFlugz.1Ausgewaehlt,team=TMFlugz.1Pilot] ^ ^0.5 ^-20

# Spieler in der dritten Person bekommen einen Hinweis, wie sie das Menü im Chat wieder aufrufen können, falls es im Chat nicht mehr vorhanden ist.
title @p[distance=..32,tag=EtiFlugz.1Ausgewaehlt,team=TMFlugz.1Pilot] actionbar ["",{"text":"Schleiche für Menü im Chat","color":"yellow","bold":true}]
