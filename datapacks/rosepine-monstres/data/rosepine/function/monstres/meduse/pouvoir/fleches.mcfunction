# Méduse. Une flèche, ou trois en éventail quand il lui reste moins de la moitié de sa vie.
scoreboard players set #trois moteur.var 0
execute on passengers if entity @s[tag=moteur.racine] if score @s moteur.vie matches ..41000 run scoreboard players set #trois moteur.var 1
execute unless entity @n[tag=moteur.proie,distance=..48] run return 0
execute positioned ^ ^3.1 ^1.4 facing entity @n[tag=moteur.proie,distance=..48] eyes run function rosepine:monstres/meduse/pouvoir/fleche
execute if score #trois moteur.var matches 1 positioned ^ ^3.1 ^1.4 facing entity @n[tag=moteur.proie,distance=..48] eyes rotated ~14 ~ run function rosepine:monstres/meduse/pouvoir/fleche
execute if score #trois moteur.var matches 1 positioned ^ ^3.1 ^1.4 facing entity @n[tag=moteur.proie,distance=..48] eyes rotated ~-14 ~ run function rosepine:monstres/meduse/pouvoir/fleche
playsound minecraft:entity.arrow.shoot hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
playsound minecraft:item.crossbow.shoot hostile @a[distance=..48] ~ ~ ~ 1.4 0.7
