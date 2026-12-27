# Deux fois par seconde. Trois apparitions au plus par passage, pour ne jamais ralentir le jeu.
schedule function rosepine:habitants/boucle 10t replace
execute if score #montage rosepine.var matches 1 run return 0
scoreboard players add #tour rosepine.var 1
execute if score #tour rosepine.var matches 10.. run scoreboard players set #tour rosepine.var 0
scoreboard players set #budget rosepine.var 3
execute store result score #difficulte rosepine.var run difficulty
execute unless score #difficulte rosepine.var matches 0 run function rosepine:habitants/apparitions
execute if score #tour rosepine.var matches 0 run function rosepine:habitants/absents/compter
execute if score #tour rosepine.var matches 1 run function rosepine:habitants/absents/constater
function rosepine:habitants/chef/surveiller
