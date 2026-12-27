# Dryade, animation « racines », pose 3
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/dryade/coup/racines_3
