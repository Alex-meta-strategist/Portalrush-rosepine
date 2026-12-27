# Dryade. Choisit une attaque selon la distance (#p1 proche, #p2 moyenne, #p3 loin) et le hasard (#h).
scoreboard players set #p1 moteur.var 0
scoreboard players set #p2 moteur.var 0
scoreboard players set #p3 moteur.var 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..17] run scoreboard players set #p3 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..17] run scoreboard players set #p3 moteur.var 1
execute if score #p3 moteur.var matches 0 run return 0
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..5.0] run scoreboard players set #p2 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..5.0] run scoreboard players set #p2 moteur.var 1
execute on vehicle at @s if entity @a[tag=moteur.proie,distance=..3.0] run scoreboard players set #p1 moteur.var 1
execute if score #autres moteur.var matches 1.. on vehicle at @s if entity @e[tag=moteur.proie,distance=..3.0] run scoreboard players set #p1 moteur.var 1
execute store result score #h moteur.var run random value 1..100
execute if score @s moteur.recharge2 <= #t moteur.var if score @s moteur.vie matches ..3400 run return run function rosepine:monstres/dryade/action/seve
execute if score #p1 moteur.var matches 1 run return run function rosepine:monstres/dryade/action/gifle
execute if score #p3 moteur.var matches 1 if score #h moteur.var matches ..34 run return run function rosepine:monstres/dryade/action/racines
execute if score #p3 moteur.var matches 1 if score #h moteur.var matches ..94 run return run function rosepine:monstres/dryade/action/cast
