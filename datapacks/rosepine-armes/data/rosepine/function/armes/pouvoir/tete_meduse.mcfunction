# Tête de Méduse : pétrifie quatre secondes tout ce qui se trouve devant, toutes les 20 secondes.
execute if score @s rosepine.armes.regard > #t rosepine.armes.var run return run title @s actionbar {text:"Ses yeux sont encore clos...",color:"gray"}
scoreboard players operation @s rosepine.armes.regard = #t rosepine.armes.var
scoreboard players add @s rosepine.armes.regard 400
tag @s add rosepine.armes.porteur
execute anchored eyes positioned ^ ^-.6 ^3 run tag @e[type=#rosepine:armes/ennemis,distance=..2.6] add rosepine.armes.fige
execute anchored eyes positioned ^ ^-.6 ^6.5 run tag @e[type=#rosepine:armes/ennemis,distance=..3.4] add rosepine.armes.fige
execute anchored eyes positioned ^ ^-.6 ^11 run tag @e[type=#rosepine:armes/ennemis,distance=..4.4] add rosepine.armes.fige
execute as @e[tag=rosepine.armes.fige,distance=..20] at @s run function rosepine:armes/pouvoir/tete_meduse/figer
execute anchored eyes positioned ^ ^-.3 ^1.5 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:2.0} ~ ~ ~ 0.2 0.2 0.2 0 14 normal @a[distance=..64]
execute anchored eyes positioned ^ ^-.3 ^4 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:2.0} ~ ~ ~ 0.7 0.7 0.7 0 24 normal @a[distance=..64]
execute anchored eyes positioned ^ ^-.3 ^8 run particle minecraft:dust{color:[1.0,0.42,0.68],scale:2.0} ~ ~ ~ 1.5 1.5 1.5 0 36 normal @a[distance=..64]
playsound minecraft:entity.elder_guardian.curse player @a[distance=..48] ~ ~ ~ 1 1.4
playsound minecraft:entity.cat.hiss player @a[distance=..48] ~ ~ ~ 1.6 0.6
tag @s remove rosepine.armes.porteur
