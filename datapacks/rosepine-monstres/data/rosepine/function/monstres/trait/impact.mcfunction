# Le trait touche une proie.
execute if entity @s[tag=rosepine.monstres.epine] positioned ~ ~-1 ~ as @e[type=#moteur:cibles,tag=moteur.proie,distance=..2.2] run function moteur:frapper {degats:4,magie:100,element:"sift",par:"@n[type=minecraft:husk,tag=rosepine.monstres.dryade,distance=..48]"}
execute if entity @s[tag=rosepine.monstres.fleche] positioned ~ ~-1 ~ as @e[type=#moteur:cibles,tag=moteur.proie,distance=..2.2] run function moteur:frapper {degats:6,magie:100,element:"end",par:"@n[type=minecraft:husk,tag=rosepine.monstres.meduse,distance=..64]"}
execute if entity @s[tag=rosepine.monstres.fleche] positioned ~ ~-1 ~ run effect give @a[tag=moteur.proie,distance=..2.2] minecraft:poison 3 1
execute if entity @s[tag=rosepine.monstres.epine] run particle minecraft:block{block_state:"minecraft:azalea_leaves"} ~ ~ ~ .3 .3 .3 0.1 22 normal @a[distance=..64]
execute if entity @s[tag=rosepine.monstres.fleche] run particle minecraft:dust{color:[1.0,0.42,0.68],scale:1.6} ~ ~ ~ .3 .3 .3 0 20 normal @a[distance=..64]
playsound minecraft:entity.arrow.hit hostile @a[distance=..48] ~ ~ ~ 1.2 0.8
kill @s
