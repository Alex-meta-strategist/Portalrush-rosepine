# Exécutée par chaque ennemi pris dans le regard : il ne bouge plus et n'attaque plus.
tag @s remove rosepine.armes.fige
damage @s 14 minecraft:magic by @p[tag=rosepine.armes.porteur]
effect give @s minecraft:slowness 4 9 true
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation @s moteur.recharge = #t moteur.var
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players add @s moteur.recharge 80
particle minecraft:block{block_state:"minecraft:stone"} ~ ~1.2 ~ .5 .9 .5 0.1 60 normal @a[distance=..64]
playsound minecraft:block.stone.place player @a[distance=..48] ~ ~ ~ 1.6 0.5
