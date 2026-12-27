# Il a foncé dans un mur : sonné deux secondes et demie, c'est le moment de frapper.
function rosepine:monstres/minotaure/pouvoir/charge_fin
playsound minecraft:entity.generic.explode hostile @a[distance=..48] ~ ~ ~ 1.2 0.8
playsound minecraft:entity.ravager.stunned hostile @a[distance=..48] ~ ~ ~ 1.4 0.8
particle minecraft:block{block_state:"minecraft:stone_bricks"} ^ ^1.6 ^1.3 .5 .8 .5 0.2 60 normal @a[distance=..64]
execute on passengers if entity @s[tag=moteur.racine] run function rosepine:monstres/minotaure/action/sonne
