# À chaque tick : œufs qui viennent d'être posés, puis les pouvoirs en cours.
execute as @e[type=minecraft:wolf,tag=rosepine.monstres.oeuf] at @s run function rosepine:monstres/oeufs/eclore
execute if score #ros_trait moteur.var >= #t moteur.var as @e[type=minecraft:snowball,tag=rosepine.monstres.trait] at @s run function rosepine:monstres/trait/vol
execute if score #ros_racine moteur.var >= #t moteur.var as @e[type=minecraft:marker,tag=rosepine.monstres.racines] at @s run function rosepine:monstres/dryade/pouvoir/racines_attendre
execute as @a[scores={rosepine.monstres.libre=1..}] at @s run function rosepine:monstres/meduse/pouvoir/pierre_tenir
