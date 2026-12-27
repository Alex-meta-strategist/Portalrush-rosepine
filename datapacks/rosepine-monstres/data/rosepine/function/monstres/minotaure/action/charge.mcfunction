# Minotaure. Commence l'action « charge ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 56..70
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 130
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function rosepine:monstres/minotaure/anim/charge
