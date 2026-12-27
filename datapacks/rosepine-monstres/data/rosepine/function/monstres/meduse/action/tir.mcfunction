# Méduse. Commence l'action « tir ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 48..62
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function rosepine:monstres/meduse/anim/tir
