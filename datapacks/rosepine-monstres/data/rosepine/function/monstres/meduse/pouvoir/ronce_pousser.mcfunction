# Une ronce sort du sol, ici.
function rosepine:monstres/invoquer/ronce
tag @n[type=minecraft:item_display,tag=rosepine.monstres.racine.ronce,tag=!rosepine.monstres.renfort,distance=..6] add rosepine.monstres.renfort
particle minecraft:block{block_state:"minecraft:rooted_dirt"} ~ ~.4 ~ .8 .4 .8 0.2 60 normal @a[distance=..64]
