# Attend que chaque coffre soit chargé, puis le remplace par un coffre neuf.
execute unless loaded -142 103 22 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 126 104 -74 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -64 94 -148 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 141 101 60 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -118 109 105 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 39 110 -155 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 58 101 14 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 101 101 -30 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 12 101 104 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 75 101 22 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 88 101 49 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -63 101 14 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 29 101 101 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 24 101 -45 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -21 101 71 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -91 101 -14 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 34 101 85 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -106 101 -30 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 85 101 34 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -2 101 33 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -90 101 -40 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 88 101 -26 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -56 101 40 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -13 101 -69 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded 14 101 23 run return run schedule function rosepine:butin/remplir 20t replace
execute unless loaded -19 101 22 run return run schedule function rosepine:butin/remplir 20t replace
data merge block -142 103 22 {Items:[]}
setblock -142 103 22 minecraft:air
setblock -142 103 22 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/arbre_mere"}
data merge block 126 104 -74 {Items:[]}
setblock 126 104 -74 minecraft:air
setblock 126 104 -74 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/arbre_mere"}
data merge block -64 94 -148 {Items:[]}
setblock -64 94 -148 minecraft:air
setblock -64 94 -148 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/arbre_mere"}
data merge block 141 101 60 {Items:[]}
setblock 141 101 60 minecraft:air
setblock 141 101 60 minecraft:chest[facing=west]{LootTable:"rosepine:coffres/roncier"}
data merge block -118 109 105 {Items:[]}
setblock -118 109 105 minecraft:air
setblock -118 109 105 minecraft:chest[facing=west]{LootTable:"rosepine:coffres/roncier"}
data merge block 39 110 -155 {Items:[]}
setblock 39 110 -155 minecraft:air
setblock 39 110 -155 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/roncier"}
data merge block 58 101 14 {Items:[]}
setblock 58 101 14 minecraft:air
setblock 58 101 14 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/pierre"}
data merge block 101 101 -30 {Items:[]}
setblock 101 101 -30 minecraft:air
setblock 101 101 -30 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/haie"}
data merge block 12 101 104 {Items:[]}
setblock 12 101 104 minecraft:air
setblock 12 101 104 minecraft:chest[facing=south]{LootTable:"rosepine:coffres/haie"}
data merge block 75 101 22 {Items:[]}
setblock 75 101 22 minecraft:air
setblock 75 101 22 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/pierre"}
data merge block 88 101 49 {Items:[]}
setblock 88 101 49 minecraft:air
setblock 88 101 49 minecraft:chest[facing=west]{LootTable:"rosepine:coffres/haie"}
data merge block -63 101 14 {Items:[]}
setblock -63 101 14 minecraft:air
setblock -63 101 14 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/pierre"}
data merge block 29 101 101 {Items:[]}
setblock 29 101 101 minecraft:air
setblock 29 101 101 minecraft:chest[facing=south]{LootTable:"rosepine:coffres/haie"}
data merge block 24 101 -45 {Items:[]}
setblock 24 101 -45 minecraft:air
setblock 24 101 -45 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/pierre"}
data merge block -21 101 71 {Items:[]}
setblock -21 101 71 minecraft:air
setblock -21 101 71 minecraft:chest[facing=north]{LootTable:"rosepine:coffres/pierre"}
data merge block -91 101 -14 {Items:[]}
setblock -91 101 -14 minecraft:air
setblock -91 101 -14 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/haie"}
data merge block 34 101 85 {Items:[]}
setblock 34 101 85 minecraft:air
setblock 34 101 85 minecraft:chest[facing=north]{LootTable:"rosepine:coffres/haie"}
data merge block -106 101 -30 {Items:[]}
setblock -106 101 -30 minecraft:air
setblock -106 101 -30 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/haie"}
data merge block 85 101 34 {Items:[]}
setblock 85 101 34 minecraft:air
setblock 85 101 34 minecraft:chest[facing=west]{LootTable:"rosepine:coffres/haie"}
data merge block -2 101 33 {Items:[]}
setblock -2 101 33 minecraft:air
setblock -2 101 33 minecraft:chest[facing=south]{LootTable:"rosepine:coffres/pierre"}
data merge block -90 101 -40 {Items:[]}
setblock -90 101 -40 minecraft:air
setblock -90 101 -40 minecraft:chest[facing=north]{LootTable:"rosepine:coffres/cour"}
data merge block 88 101 -26 {Items:[]}
setblock 88 101 -26 minecraft:air
setblock 88 101 -26 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/cour"}
data merge block -56 101 40 {Items:[]}
setblock -56 101 40 minecraft:air
setblock -56 101 40 minecraft:chest[facing=west]{LootTable:"rosepine:coffres/cour"}
data merge block -13 101 -69 {Items:[]}
setblock -13 101 -69 minecraft:air
setblock -13 101 -69 minecraft:chest[facing=west]{LootTable:"rosepine:coffres/cour_visage"}
data merge block 14 101 23 {Items:[]}
setblock 14 101 23 minecraft:air
setblock 14 101 23 minecraft:chest[facing=south]{LootTable:"rosepine:coffres/meduse"}
data merge block -19 101 22 {Items:[]}
setblock -19 101 22 minecraft:air
setblock -19 101 22 minecraft:chest[facing=east]{LootTable:"rosepine:coffres/meduse_arc"}
forceload remove -142 22
forceload remove 126 -74
forceload remove -64 -148
forceload remove 141 60
forceload remove -118 105
forceload remove 39 -155
forceload remove 58 14
forceload remove 101 -30
forceload remove 12 104
forceload remove 75 22
forceload remove 88 49
forceload remove -63 14
forceload remove 29 101
forceload remove 24 -45
forceload remove -21 71
forceload remove -91 -14
forceload remove 34 85
forceload remove -106 -30
forceload remove 85 34
forceload remove -2 33
forceload remove -90 -40
forceload remove 88 -26
forceload remove -56 40
forceload remove -13 -69
forceload remove 14 23
forceload remove -19 22
# Ces deux tronçons doivent rester chargés : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
tellraw @a {text:"Les coffres sont de nouveau pleins.",color:"green"}
