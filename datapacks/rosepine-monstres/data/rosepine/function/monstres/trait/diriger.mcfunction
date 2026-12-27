# Exécutée par un trait tout neuf, tourné vers sa cible : lui donne sa vitesse et note l'heure.
execute store result entity @s Item.components."minecraft:custom_data".lance_a int 1 run scoreboard players get #t moteur.var
data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos
kill @e[type=minecraft:marker,tag=moteur.vecteur]
scoreboard players operation #ros_trait moteur.var = #t moteur.var
scoreboard players add #ros_trait moteur.var 60
tag @s remove moteur.neuf
