# Dryade, animation « cast », pose 2
scoreboard players set @s moteur.pose 3
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/dryade/coup/cast_2
