# Avance d'un demi-bloc vers la cible, jusqu'à la toucher ou rencontrer un mur.
execute if entity @e[tag=rosepine.monstres.vise,distance=..1.9] run return run scoreboard players set #vu moteur.var 1
execute positioned ~ ~-1.5 ~ if entity @e[tag=rosepine.monstres.vise,distance=..1.3] run return run scoreboard players set #vu moteur.var 1
execute positioned ~ ~-3.2 ~ if entity @e[tag=rosepine.monstres.vise,distance=..1.3] run return run scoreboard players set #vu moteur.var 1
execute unless block ~ ~ ~ #rosepine:transparent run return 0
scoreboard players add #pas moteur.var 1
execute if score #pas moteur.var matches 80.. run return 0
execute positioned ^ ^ ^.5 run function rosepine:monstres/vue/avancer
