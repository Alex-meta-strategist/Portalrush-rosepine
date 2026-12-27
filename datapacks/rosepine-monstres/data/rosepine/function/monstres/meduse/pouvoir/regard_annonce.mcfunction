# Méduse se cache les yeux : une seconde pour se tourner, se cacher derrière une colonne ou lever un bouclier.
scoreboard players set @a rosepine.monstres.pierre 0
execute as @a[tag=moteur.proie,distance=..40] run title @s times 3 24 8
execute as @a[tag=moteur.proie,distance=..40] run title @s subtitle {text:"Dos tourné, colonne ou bouclier",color:"gray"}
execute as @a[tag=moteur.proie,distance=..40] run title @s title {text:"Ne la regarde pas !",color:"light_purple"}
playsound minecraft:block.bell.resonate hostile @a[distance=..48] ~ ~ ~ 2 0.6
playsound minecraft:entity.cat.hiss hostile @a[distance=..48] ~ ~ ~ 2 0.5
