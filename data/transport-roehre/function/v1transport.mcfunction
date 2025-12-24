# Nur wenn Luft sich voraus befindet, wird geprüft ob sich um das Interaktionsobjekt Falltüren befinden. Falls dass der Fall ist, wird ihm der Wert eins gesetzt.
execute store success score @s PZTranPR.1Wert if block ^ ^ ^1 minecraft:air
execute store success score @s[scores={PZTranPR.1Wert=1}] PZTranPR.1Wert positioned ^ ^ ^1 run clone ~-1 ~ ~-1 ~1 ~ ~1 ~-1 ~ ~-1 filtered minecraft:oak_trapdoor force

# Wenn voraus Glasblöcke sind, wird ihm der Wert eins zugewiesen.
execute store success score @s[scores={PZTranPR.1Wert=0}] PZTranPR.1Wert if block ^ ^ ^1 #minecraft:impermeable

# Solange kein Glasblock links, rechts, oben oder unten gefunden wird, bleibt der Wert bei null, ansonsten wird er eins. Dabei wird dann auch das Interaktionsobjekt neu ausgerichtet, sodass es in die neue Richtung schaut.
execute store success score @s[scores={PZTranPR.1Wert=0}] PZTranPR.1Wert if block ^1 ^ ^ #minecraft:impermeable run teleport @s ~ ~ ~ facing ^1 ^ ^
execute store success score @s[scores={PZTranPR.1Wert=0}] PZTranPR.1Wert if block ^-1 ^ ^ #minecraft:impermeable run teleport @s ~ ~ ~ facing ^-1 ^ ^
execute store success score @s[scores={PZTranPR.1Wert=0}] PZTranPR.1Wert if block ^ ^1 ^ #minecraft:impermeable run teleport @s ~ ~ ~ facing ^ ^1 ^
execute store success score @s[scores={PZTranPR.1Wert=0}] PZTranPR.1Wert if block ^ ^-1 ^ #minecraft:impermeable run teleport @s ~ ~ ~ facing ^ ^-1 ^

# Nur wenn Glasblöcke in eine bestimmte Richtung vorhanden sind oder Falltüren um das Interaktionsobjekt herum liegen, wird dieses nach vorne bewegt.
execute at @s[scores={PZTranPR.1Wert=1}] run teleport @s ^ ^ ^1

# Falls nichts davon gefunden wurde, wird es entfernt.
kill @s[scores={PZTranPR.1Wert=0}]
