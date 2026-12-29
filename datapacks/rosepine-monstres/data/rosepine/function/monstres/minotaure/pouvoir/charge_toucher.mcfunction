# Exécutée par celui qui se trouve sur le passage : une seule fois par charge.
tag @s add rosepine.monstres.renverse
function moteur:frapper {degats:1.3,magie:50,element:"nether",par:"@n[tag=moteur.frappeur]"}
effect give @s minecraft:levitation 1 4 true
execute at @s run playsound minecraft:entity.goat.ram_impact hostile @a[distance=..48] ~ ~ ~ 1.6 0.5
