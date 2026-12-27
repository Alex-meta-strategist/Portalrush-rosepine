# Dryade. Lance une épine vers la proie : tout droit, on l'évite d'un pas de côté.
execute unless entity @n[tag=moteur.proie,distance=..40] run return 0
execute positioned ^.5 ^1.7 ^1 run summon minecraft:snowball ~ ~ ~ {Tags:["rosepine.monstres.trait","rosepine.monstres.epine","moteur.neuf"],NoGravity:1b,Item:{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"rosepine:monstres/dryade/fx_epine"}}}
execute as @n[type=minecraft:snowball,tag=rosepine.monstres.trait,tag=moteur.neuf] at @s facing entity @n[tag=moteur.proie,distance=..48] eyes positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^1 {Tags:["moteur.vecteur"]}
execute as @n[type=minecraft:snowball,tag=rosepine.monstres.trait,tag=moteur.neuf] run function rosepine:monstres/trait/diriger
playsound minecraft:entity.arrow.shoot hostile @a[distance=..48] ~ ~ ~ 1.1 0.7
playsound minecraft:block.azalea_leaves.break hostile @a[distance=..48] ~ ~ ~ 1.2 1.2
