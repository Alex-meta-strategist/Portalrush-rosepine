# Exécutée par chaque joueur : la regarde-t-il, sans colonne entre eux ?
execute if score @s rosepine.monstres.libre matches 1.. run return 0
scoreboard players set #face moteur.var 0
execute anchored eyes facing entity @n[tag=rosepine.monstres.vise,distance=..48] eyes anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..0.78] run scoreboard players set #face moteur.var 1
execute if score #face moteur.var matches 0 run return 0
function rosepine:monstres/vue/chercher
execute if score #vu moteur.var matches 0 run return 0
execute if score @s rosepine.monstres.bouclier >= #t moteur.var run return run function rosepine:monstres/meduse/pouvoir/reflet
scoreboard players add @s rosepine.monstres.pierre 1
effect give @s minecraft:slowness 1 2 true
particle minecraft:block{block_state:"minecraft:stone"} ~ ~.3 ~ .3 .3 .3 0.02 8 normal @a[distance=..64]
execute if score @s rosepine.monstres.pierre matches 1..3 run title @s actionbar {text:"Tes jambes s'alourdissent...",color:"gray"}
execute if score @s rosepine.monstres.pierre matches 4..6 run title @s actionbar {text:"Tes bras deviennent de la pierre !",color:"white"}
playsound minecraft:block.stone.place hostile @s ~ ~ ~ 1.2 0.7
execute if score @s rosepine.monstres.pierre matches 7.. run function rosepine:monstres/meduse/pouvoir/pierre_prendre
