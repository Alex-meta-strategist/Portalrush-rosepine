# Ronce. Le fouet s'enroule : la proie est ralentie.
execute positioned ^ ^.6 ^3.4 run effect give @a[tag=moteur.proie,distance=..2.4] minecraft:slowness 2 2
execute positioned ^ ^.6 ^3.4 if entity @a[tag=moteur.proie,distance=..2.4] run playsound minecraft:block.vine.place hostile @a[distance=..48] ~ ~ ~ 1.4 0.7
