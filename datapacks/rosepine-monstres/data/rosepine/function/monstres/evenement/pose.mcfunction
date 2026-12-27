# Le moteur demande « pose » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=rosepine.monstres.racine.dryade] run return run function rosepine:monstres/dryade/jouer_pose with storage moteur:tmp
execute if entity @s[tag=rosepine.monstres.racine.ronce] run return run function rosepine:monstres/ronce/jouer_pose with storage moteur:tmp
execute if entity @s[tag=rosepine.monstres.racine.minotaure] run return run function rosepine:monstres/minotaure/jouer_pose with storage moteur:tmp
execute if entity @s[tag=rosepine.monstres.racine.meduse] run return run function rosepine:monstres/meduse/jouer_pose with storage moteur:tmp
