# Un garde demande si une proie est assez proche pour le réveiller ou le retenir. Une ligne par monstre.
execute if entity @s[tag=rosepine.monstres.racine.dryade] if entity @a[tag=moteur.proie,distance=..24] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=rosepine.monstres.racine.ronce] if entity @a[tag=moteur.proie,distance=..8] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=rosepine.monstres.racine.minotaure] if entity @a[tag=moteur.proie,distance=..13] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=rosepine.monstres.racine.meduse] if entity @a[tag=moteur.proie,distance=..34] run scoreboard players set #proche moteur.var 1
