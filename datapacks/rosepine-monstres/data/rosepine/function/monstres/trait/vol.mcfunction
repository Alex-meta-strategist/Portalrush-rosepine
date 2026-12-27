# À chaque tick, exécutée par le trait en vol.
execute if entity @s[tag=rosepine.monstres.epine] run particle minecraft:happy_villager ~ ~.1 ~ .05 .05 .05 0 1 force @a[distance=..64]
execute if entity @s[tag=rosepine.monstres.fleche] run particle minecraft:dust{color:[1.0,0.42,0.68],scale:1.1} ~ ~.1 ~ .04 .04 .04 0 3 force @a[distance=..64]
execute positioned ~ ~-1 ~ if entity @e[type=#moteur:cibles,tag=moteur.proie,distance=..1.9] run return run function rosepine:monstres/trait/impact
execute store result score #fin moteur.var run data get entity @s Item.components."minecraft:custom_data".lance_a
scoreboard players add #fin moteur.var 50
execute if score #fin moteur.var <= #t moteur.var run kill @s
