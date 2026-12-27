# Exécutée par celui qui se trouve sur le passage : une seule fois par charge.
tag @s add rosepine.monstres.renverse
damage @s 12 minecraft:mob_attack by @n[tag=moteur.frappeur]
effect give @s minecraft:levitation 1 4 true
execute at @s run playsound minecraft:entity.goat.ram_impact hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
