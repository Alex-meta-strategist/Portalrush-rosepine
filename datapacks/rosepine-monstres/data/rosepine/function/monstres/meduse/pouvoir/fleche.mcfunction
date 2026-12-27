# Une flèche part d'ici, dans la direction d'exécution.
summon minecraft:snowball ~ ~ ~ {Tags:["rosepine.monstres.trait","rosepine.monstres.fleche","moteur.neuf"],NoGravity:1b,Item:{id:"minecraft:arrow",count:1,components:{"minecraft:item_model":"rosepine:monstres/meduse/fx_fleche"}}}
execute positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^1.15 {Tags:["moteur.vecteur"]}
execute as @n[type=minecraft:snowball,tag=rosepine.monstres.trait,tag=moteur.neuf] run function rosepine:monstres/trait/diriger
