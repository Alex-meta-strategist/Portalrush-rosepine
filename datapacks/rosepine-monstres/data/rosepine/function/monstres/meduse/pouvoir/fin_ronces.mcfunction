# Quand Méduse tombe, ses ronces fanent avec elle, et la pierre lâche tout le monde (appelée par #moteur:mort).
execute unless entity @s[tag=rosepine.monstres.racine.meduse] run return 0
execute as @e[type=minecraft:item_display,tag=rosepine.monstres.renfort,scores={moteur.mort=0},distance=..80] on vehicle run kill @s
execute as @a[scores={rosepine.monstres.libre=1..}] run scoreboard players set @s rosepine.monstres.libre 1
