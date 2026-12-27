execute if entity @s[tag=rosepine.monstres.oeuf.dryade] run function rosepine:monstres/invoquer/dryade
execute if entity @s[tag=rosepine.monstres.oeuf.ronce] run function rosepine:monstres/invoquer/ronce
execute if entity @s[tag=rosepine.monstres.oeuf.minotaure] run function rosepine:monstres/invoquer/minotaure
execute if entity @s[tag=rosepine.monstres.oeuf.meduse] run function rosepine:monstres/invoquer/meduse
tag @s remove rosepine.monstres.oeuf
tp @s ~ -400 ~
kill @s
