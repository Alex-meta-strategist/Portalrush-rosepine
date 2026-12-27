# Un habitant trop loin des joueurs est retiré : il réapparaîtra à son poste (appelé par #gardes:libere).
execute unless entity @s[tag=rosepine.habitant] run return 0
execute store result storage rosepine:tmp n int 1 run scoreboard players get @s gardes.poste
data modify storage rosepine:tmp etat set value 0
function rosepine:habitants/noter with storage rosepine:tmp
