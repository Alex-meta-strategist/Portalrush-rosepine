# Méduse, animation « queue », pose 2
scoreboard players set @s moteur.pose 137
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
