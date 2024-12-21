# Der Spieler erhält die Elytren in dem Rüstungsslot.
item replace entity @s armor.chest with minecraft:elytra[minecraft:lore=['"Rückgabe bei Landung"'],minecraft:custom_name='{"text":"Leih-Elytren","color":"yellow","bold":true}',minecraft:custom_data={EigElyAb.1Alle:true,EigElyAb.1Elytren:true},minecraft:enchantment_glint_override=true]

# Für den Abschuss erhält der Spieler den Effekt Schwebekraft und damit er bei einem eventuellen Aufprall nicht so viel Schaden erhält, bekommt er den Resistenz-Effekt, welcher unendlich lange gilt, solange er nicht landet.
effect give @s minecraft:levitation 1 100 true
effect give @s minecraft:resistance infinite 255 true

# Das Etikett wird vergeben um Spieler die gleiten einfacher zu erkennen.
tag @s add EtiElyAb.1Abflug
