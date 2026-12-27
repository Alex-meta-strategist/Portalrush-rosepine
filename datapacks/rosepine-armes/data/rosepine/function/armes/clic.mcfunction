# Clic droit : le sceptre ou la tête ?
scoreboard players set @s rosepine.armes.clic 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:sceptre_seve"}] run return run function rosepine:armes/pouvoir/sceptre_seve
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:tete_meduse"}] run return run function rosepine:armes/pouvoir/tete_meduse
