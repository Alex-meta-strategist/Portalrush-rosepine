# Méduse. Commence l'action « aveuglee ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 68..76
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function rosepine:monstres/meduse/anim/aveuglee
