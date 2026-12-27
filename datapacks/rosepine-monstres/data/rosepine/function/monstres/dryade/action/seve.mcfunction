# Dryade. Commence l'action « seve ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 60..76
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 240
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function rosepine:monstres/dryade/anim/seve
