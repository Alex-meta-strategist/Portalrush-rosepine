# Ce tronçon doit rester chargé : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
# la première fois, les coffres sont posés et remplis
execute unless score #installe rosepine.var matches 1 run function rosepine:butin/reinitialiser
execute unless score #installe rosepine.var matches 1 run execute as @a run function rosepine:depart
scoreboard players set #installe rosepine.var 1
scoreboard players set #montage rosepine.var 0
tellraw @a {text:"Rosépine est prête.",color:"green"}
