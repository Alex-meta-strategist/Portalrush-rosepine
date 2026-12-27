# Ronce, animation « morsure », pose 2
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
