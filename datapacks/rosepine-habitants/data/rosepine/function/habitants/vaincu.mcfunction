# Un habitant meurt : son poste reste vide. En mode paisible, il reviendra (appelé par #gardes:vaincu).
execute unless entity @s[tag=rosepine.habitant] run return 0
execute store result storage rosepine:tmp n int 1 run scoreboard players get @s gardes.poste
execute store result score #difficulte rosepine.var run difficulty
data modify storage rosepine:tmp etat set value 2
execute if score #difficulte rosepine.var matches 0 run data modify storage rosepine:tmp etat set value 0
function rosepine:habitants/noter with storage rosepine:tmp
execute if entity @s[tag=gardes.chef] unless score #difficulte rosepine.var matches 0 run function rosepine:habitants/chef/victoire
