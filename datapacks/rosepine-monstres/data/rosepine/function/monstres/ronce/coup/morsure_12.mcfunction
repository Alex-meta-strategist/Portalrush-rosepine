# Ronce. Action « morsure », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^2 as @e[type=#moteur:cibles,distance=..1.8] run damage @s 8 minecraft:mob_attack by @n[tag=moteur.frappeur]
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 1.2 0.7
