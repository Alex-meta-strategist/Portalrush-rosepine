# Un joueur a frappé : si l'arme a un pouvoir, il se déclenche (au plus une fois toutes les 9 ticks).
advancement revoke @s only rosepine:armes/coup_porte
execute if score @s rosepine.armes.pouvoir > #t rosepine.armes.var run return 0
scoreboard players operation @s rosepine.armes.pouvoir = #t rosepine.armes.var
scoreboard players add @s rosepine.armes.pouvoir 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:fouet_ronce"}] run return run function rosepine:armes/pouvoir/fouet_ronce
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:labrys"}] run return run function rosepine:armes/pouvoir/labrys
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:harpe"}] run return run function rosepine:armes/pouvoir/harpe
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:arc_meduse"}] run return run function rosepine:armes/pouvoir/arc_meduse
