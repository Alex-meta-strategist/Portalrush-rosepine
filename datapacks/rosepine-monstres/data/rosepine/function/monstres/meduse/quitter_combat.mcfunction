# Méduse. Cache sa barre de vie et renvoie ses renforts.
bossbar set rosepine:monstres/meduse players
execute as @e[type=minecraft:item_display,tag=rosepine.monstres.renfort] at @s run function moteur:monstre/effacer
