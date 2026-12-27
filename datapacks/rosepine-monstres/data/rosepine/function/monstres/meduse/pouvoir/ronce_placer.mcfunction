# Cherche le sol le plus proche d'ici ; rien si quatre ronces sont déjà là, ou s'il n'y a pas la place.
scoreboard players set #r moteur.var 0
execute as @e[type=minecraft:item_display,tag=rosepine.monstres.renfort,scores={moteur.mort=0},distance=..80] run scoreboard players add #r moteur.var 1
execute if score #r moteur.var matches 4.. run return 0
execute positioned ~ ~ ~ if block ~ ~ ~ #rosepine:transparent if block ~ ~1 ~ #rosepine:transparent if block ~ ~2 ~ #rosepine:transparent unless block ~ ~-1 ~ #rosepine:transparent run return run function rosepine:monstres/meduse/pouvoir/ronce_pousser
execute positioned ~ ~-1 ~ if block ~ ~ ~ #rosepine:transparent if block ~ ~1 ~ #rosepine:transparent if block ~ ~2 ~ #rosepine:transparent unless block ~ ~-1 ~ #rosepine:transparent run return run function rosepine:monstres/meduse/pouvoir/ronce_pousser
execute positioned ~ ~1 ~ if block ~ ~ ~ #rosepine:transparent if block ~ ~1 ~ #rosepine:transparent if block ~ ~2 ~ #rosepine:transparent unless block ~ ~-1 ~ #rosepine:transparent run return run function rosepine:monstres/meduse/pouvoir/ronce_pousser
execute positioned ~ ~-2 ~ if block ~ ~ ~ #rosepine:transparent if block ~ ~1 ~ #rosepine:transparent if block ~ ~2 ~ #rosepine:transparent unless block ~ ~-1 ~ #rosepine:transparent run return run function rosepine:monstres/meduse/pouvoir/ronce_pousser
execute positioned ~ ~2 ~ if block ~ ~ ~ #rosepine:transparent if block ~ ~1 ~ #rosepine:transparent if block ~ ~2 ~ #rosepine:transparent unless block ~ ~-1 ~ #rosepine:transparent run return run function rosepine:monstres/meduse/pouvoir/ronce_pousser
