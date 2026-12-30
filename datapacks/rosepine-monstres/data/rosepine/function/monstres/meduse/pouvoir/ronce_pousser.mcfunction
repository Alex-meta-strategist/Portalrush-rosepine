# Une ronce sort du sol, ici.
function rosepine:monstres/invoquer/ronce
# un renfort du chef a moins de vie que les gardes de l'île
execute as @n[type=minecraft:item_display,tag=rosepine.monstres.racine.ronce,tag=!rosepine.monstres.renfort,distance=..6] run scoreboard players set @s moteur.vie 4000
execute as @n[type=minecraft:item_display,tag=rosepine.monstres.racine.ronce,tag=!rosepine.monstres.renfort,distance=..6] on vehicle run data modify entity @s Health set value 40f
tag @n[type=minecraft:item_display,tag=rosepine.monstres.racine.ronce,tag=!rosepine.monstres.renfort,distance=..6] add rosepine.monstres.renfort
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ~ ~.4 ~ .8 .4 .8 0.2 60 normal @a[distance=..64]
