# Méduse, animation « regard », pose 7
scoreboard players set @s moteur.pose 158
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
