# Méduse, animation « regard », pose 15
scoreboard players set @s moteur.pose 166
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function rosepine:monstres/meduse/coup/regard_26
