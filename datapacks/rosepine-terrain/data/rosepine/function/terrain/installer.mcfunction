# Monte les bâtiments. À relancer pour réparer l'île : /function rosepine:terrain/installer
# Pendant le montage, aucun habitant n'apparaît.
scoreboard players set #montage rosepine.var 1
setworldspawn 6 120 170 180 0
tellraw @a {text:"Rosépine : préparation...",color:"gold"}
function rosepine:terrain/petrifies
