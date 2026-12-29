# Une arme ramassée avant l'arrivée des affinités : elle reçoit ses points, et sa chance de bonus (appelé par #affinites:ancienne_arme).
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:fouet_ronce"}] run return run function affinites:bonus/ancienne {arme:"rosepine:armes/fouet_ronce",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:sceptre_seve"}] run return run function affinites:bonus/ancienne {arme:"rosepine:armes/sceptre_seve",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:labrys"}] run return run function affinites:bonus/ancienne {arme:"rosepine:armes/labrys",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:harpe"}] run return run function affinites:bonus/ancienne {arme:"rosepine:armes/harpe",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:arc_meduse"}] run return run function affinites:bonus/ancienne {arme:"rosepine:armes/arc_meduse",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"rosepine:tete_meduse"}] run return run function affinites:bonus/ancienne {arme:"rosepine:armes/tete_meduse",niveau:1}
