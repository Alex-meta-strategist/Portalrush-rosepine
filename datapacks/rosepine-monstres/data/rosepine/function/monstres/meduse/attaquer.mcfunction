# Méduse. Choisit une attaque selon la distance (#p1 proche, #p2 moyenne, #p3 loin) et le hasard (#h).
scoreboard players set #p1 moteur.var 0
scoreboard players set #p2 moteur.var 0
scoreboard players set #p3 moteur.var 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..30] run scoreboard players set #p3 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..30] run scoreboard players set #p3 moteur.var 1
execute if score #p3 moteur.var matches 0 run return 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..7.0] run scoreboard players set #p2 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..7.0] run scoreboard players set #p2 moteur.var 1
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..5.0] run scoreboard players set #p1 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..5.0] run scoreboard players set #p1 moteur.var 1
execute store result score #h moteur.var run random value 1..100
execute if score @s moteur.recharge2 <= #t moteur.var if score @s moteur.vie matches ..54000 if score #h moteur.var matches ..36 run return run function rosepine:monstres/meduse/action/appel
execute if score @s moteur.recharge2 <= #t moteur.var if score @s moteur.vie matches ..82000 run return run function rosepine:monstres/meduse/action/regard
execute if score #p1 moteur.var matches 1 if score #h moteur.var matches ..44 run return run function rosepine:monstres/meduse/action/queue
execute if score #p1 moteur.var matches 1 run return run function rosepine:monstres/meduse/action/griffes
execute if score #p2 moteur.var matches 1 if score #h moteur.var matches ..50 run return run function rosepine:monstres/meduse/action/queue
execute if score #p3 moteur.var matches 1 if score #h moteur.var matches ..72 run return run function rosepine:monstres/meduse/action/tir
