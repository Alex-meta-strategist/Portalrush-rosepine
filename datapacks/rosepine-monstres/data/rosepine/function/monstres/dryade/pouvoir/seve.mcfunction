# Dryade. Soigne tous les monstres de l'île autour d'elle, sauf Méduse, qui ne veut de l'aide de personne.
execute as @e[type=minecraft:husk,tag=moteur.monstre,tag=!rosepine.monstres.meduse,distance=..12] at @s run function rosepine:monstres/dryade/pouvoir/seve_soigner
particle minecraft:happy_villager ~ ~1.2 ~ 3 1 3 0.1 60 normal @a[distance=..64]
playsound minecraft:block.beacon.activate hostile @a[distance=..48] ~ ~ ~ 1 1.6
