# Pose les pétrifiés. Appelée au montage de l'île, fabriquée par terrain/placer.py.
forceload add 9 99
forceload add 38 92
forceload add 54 95
forceload add 47 81
forceload add 39 67
forceload add 32 63
forceload add -4 71
forceload add -17 62
forceload add -31 51
forceload add -41 62
forceload add -65 36
forceload add -84 21
forceload add -79 0
forceload add -92 0
forceload add -114 0
forceload add -100 -14
forceload add -94 -23
forceload add -88 -23
forceload add -74 -22
forceload add -65 0
forceload add -59 -16
forceload add -56 -17
forceload add -47 0
forceload add -35 20
forceload add -33 -19
forceload add 8 -22
forceload add -9 -22
forceload add 1 -16
forceload add 24 4
forceload add -22 5
forceload add 13 -6
forceload add -15 -7
forceload add -1 23
forceload add 5 121
forceload add -6 125
forceload add 9 128
execute unless loaded 9 101 99 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 38 101 92 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 54 101 95 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 47 101 81 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 39 101 67 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 32 101 63 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -4 101 71 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -17 101 62 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -31 101 51 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -41 101 62 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -65 101 36 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -84 101 21 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -79 101 0 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -92 101 0 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -114 101 0 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -100 101 -14 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -94 101 -23 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -88 101 -23 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -74 101 -22 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -65 101 0 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -59 101 -16 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -56 101 -17 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -47 101 0 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -35 101 20 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -33 101 -19 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 8 101 -22 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -9 101 -22 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 1 101 -16 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 24 101 4 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -22 101 5 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 13 101 -6 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -15 101 -7 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -1 101 23 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 5 101 121 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded -6 101 125 run return run schedule function rosepine:terrain/petrifies 10t replace
execute unless loaded 9 102 128 run return run schedule function rosepine:terrain/petrifies 10t replace
kill @e[type=minecraft:item_display,tag=rosepine.petrifie]
summon minecraft:item_display 9.5 101 99.5 {Tags:["rosepine.petrifie"],Rotation:[95f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 9 101 99 9 102 99 minecraft:barrier
summon minecraft:item_display 38.5 101 92.5 {Tags:["rosepine.petrifie"],Rotation:[75f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_retourne"}},transformation:{translation:[-0.1329f,1.0236f,0.1899f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 38 101 92 38 102 92 minecraft:barrier
summon minecraft:item_display 54.5 101 95.5 {Tags:["rosepine.petrifie"],Rotation:[70f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 54 101 95 54 102 95 minecraft:barrier
summon minecraft:item_display 47.5 101 81.5 {Tags:["rosepine.petrifie"],Rotation:[-30f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_garde"}},transformation:{translation:[0.1631f,1.0355f,0.3494f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 47 101 81 47 102 81 minecraft:barrier
summon minecraft:item_display 39.5 101 67.5 {Tags:["rosepine.petrifie"],Rotation:[-30f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_cache"}},transformation:{translation:[-0.0f,0.9677f,0.2751f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 39 101 67 39 102 67 minecraft:barrier
summon minecraft:item_display 32.5 101 63.5 {Tags:["rosepine.petrifie"],Rotation:[-50f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 32 101 63 32 102 63 minecraft:barrier
summon minecraft:item_display -3.5 101 71.5 {Tags:["rosepine.petrifie"],Rotation:[-95f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_a_genoux"}},transformation:{translation:[0.0016f,0.7396f,0.1695f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -4 101 71 -4 102 71 minecraft:barrier
summon minecraft:item_display -16.5 101 62.5 {Tags:["rosepine.petrifie"],Rotation:[-90f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -17 101 62 -17 102 62 minecraft:barrier
summon minecraft:item_display -30.5 101 51.5 {Tags:["rosepine.petrifie"],Rotation:[-60f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_retourne"}},transformation:{translation:[-0.1329f,1.0236f,0.1899f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -31 101 51 -31 102 51 minecraft:barrier
summon minecraft:item_display -40.5 101 62.5 {Tags:["rosepine.petrifie"],Rotation:[-130f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -41 101 62 -41 102 62 minecraft:barrier
summon minecraft:item_display -64.5 101 36.5 {Tags:["rosepine.petrifie"],Rotation:[-45f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_garde"}},transformation:{translation:[0.1631f,1.0355f,0.3494f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -65 101 36 -65 102 36 minecraft:barrier
summon minecraft:item_display -83.5 101 21.5 {Tags:["rosepine.petrifie"],Rotation:[-100f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_cache"}},transformation:{translation:[-0.0f,0.9677f,0.2751f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -84 101 21 -84 102 21 minecraft:barrier
summon minecraft:item_display -78.5 101 0.5 {Tags:["rosepine.petrifie"],Rotation:[-5f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -79 101 0 -79 102 0 minecraft:barrier
summon minecraft:item_display -91.5 101 0.5 {Tags:["rosepine.petrifie"],Rotation:[-90f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_a_genoux"}},transformation:{translation:[0.0016f,0.7396f,0.1695f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -92 101 0 -92 102 0 minecraft:barrier
summon minecraft:item_display -113.5 101 0.5 {Tags:["rosepine.petrifie"],Rotation:[-90f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -114 101 0 -114 102 0 minecraft:barrier
summon minecraft:item_display -99.5 101 -13.5 {Tags:["rosepine.petrifie"],Rotation:[90f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_retourne"}},transformation:{translation:[-0.1329f,1.0236f,0.1899f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -100 101 -14 -100 102 -14 minecraft:barrier
summon minecraft:item_display -93.5 101 -22.5 {Tags:["rosepine.petrifie"],Rotation:[20f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -94 101 -23 -94 102 -23 minecraft:barrier
summon minecraft:item_display -87.5 101 -22.5 {Tags:["rosepine.petrifie"],Rotation:[110f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_garde"}},transformation:{translation:[0.1631f,1.0355f,0.3494f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -88 101 -23 -88 102 -23 minecraft:barrier
summon minecraft:item_display -73.5 101 -21.5 {Tags:["rosepine.petrifie"],Rotation:[75f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_cache"}},transformation:{translation:[-0.0f,0.9677f,0.2751f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -74 101 -22 -74 102 -22 minecraft:barrier
summon minecraft:item_display -64.5 101 0.5 {Tags:["rosepine.petrifie"],Rotation:[90f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -65 101 0 -65 102 0 minecraft:barrier
summon minecraft:item_display -58.5 101 -15.5 {Tags:["rosepine.petrifie"],Rotation:[10f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_a_genoux"}},transformation:{translation:[0.0016f,0.7396f,0.1695f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -59 101 -16 -59 102 -16 minecraft:barrier
summon minecraft:item_display -55.5 101 -16.5 {Tags:["rosepine.petrifie"],Rotation:[80f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -56 101 -17 -56 102 -17 minecraft:barrier
summon minecraft:item_display -46.5 101 0.5 {Tags:["rosepine.petrifie"],Rotation:[90f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_retourne"}},transformation:{translation:[-0.1329f,1.0236f,0.1899f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -47 101 0 -47 102 0 minecraft:barrier
summon minecraft:item_display -34.5 101 20.5 {Tags:["rosepine.petrifie"],Rotation:[60f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -35 101 20 -35 102 20 minecraft:barrier
summon minecraft:item_display -32.5 101 -18.5 {Tags:["rosepine.petrifie"],Rotation:[5f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_garde"}},transformation:{translation:[0.1631f,1.0355f,0.3494f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -33 101 -19 -33 102 -19 minecraft:barrier
summon minecraft:item_display 8.5 101 -21.5 {Tags:["rosepine.petrifie"],Rotation:[20f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_a_genoux"}},transformation:{translation:[0.0016f,0.7396f,0.1695f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 8 101 -22 8 102 -22 minecraft:barrier
summon minecraft:item_display -8.5 101 -21.5 {Tags:["rosepine.petrifie"],Rotation:[160f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_cache"}},transformation:{translation:[-0.0f,0.9677f,0.2751f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -9 101 -22 -9 102 -22 minecraft:barrier
summon minecraft:item_display 1.5 101 -15.5 {Tags:["rosepine.petrifie"],Rotation:[5f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_garde"}},transformation:{translation:[0.1631f,1.0355f,0.3494f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 1 101 -16 1 102 -16 minecraft:barrier
summon minecraft:item_display 24.5 101 4.5 {Tags:["rosepine.petrifie"],Rotation:[-75f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_cache"}},transformation:{translation:[-0.0f,0.9677f,0.2751f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 24 101 4 24 102 4 minecraft:barrier
summon minecraft:item_display -21.5 101 5.5 {Tags:["rosepine.petrifie"],Rotation:[-105f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_a_genoux"}},transformation:{translation:[0.0016f,0.7396f,0.1695f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -22 101 5 -22 102 5 minecraft:barrier
summon minecraft:item_display 13.5 101 -5.5 {Tags:["rosepine.petrifie"],Rotation:[65f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_garde"}},transformation:{translation:[0.1631f,1.0355f,0.3494f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 13 101 -6 13 102 -6 minecraft:barrier
summon minecraft:item_display -14.5 101 -6.5 {Tags:["rosepine.petrifie"],Rotation:[115f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -15 101 -7 -15 102 -7 minecraft:barrier
summon minecraft:item_display -0.5 101 23.5 {Tags:["rosepine.petrifie"],Rotation:[-180f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_retourne"}},transformation:{translation:[-0.1329f,1.0236f,0.1899f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -1 101 23 -1 102 23 minecraft:barrier
summon minecraft:item_display 5.5 101 121.5 {Tags:["rosepine.petrifie"],Rotation:[0f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 5 101 121 5 102 121 minecraft:barrier
summon minecraft:item_display -5.5 101 125.5 {Tags:["rosepine.petrifie"],Rotation:[-10f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_se_retourne"}},transformation:{translation:[-0.1329f,1.0236f,0.1899f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill -6 101 125 -6 102 125 minecraft:barrier
summon minecraft:item_display 9.5 102 128.5 {Tags:["rosepine.petrifie"],Rotation:[5f,0f],view_range:1.5f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rosepine:decor/petrifie_fuit"}},transformation:{translation:[0.0337f,1.0557f,0.1258f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
fill 9 102 128 9 103 128 minecraft:barrier
forceload remove 9 99
forceload remove 38 92
forceload remove 54 95
forceload remove 47 81
forceload remove 39 67
forceload remove 32 63
forceload remove -4 71
forceload remove -17 62
forceload remove -31 51
forceload remove -41 62
forceload remove -65 36
forceload remove -84 21
forceload remove -79 0
forceload remove -92 0
forceload remove -114 0
forceload remove -100 -14
forceload remove -94 -23
forceload remove -88 -23
forceload remove -74 -22
forceload remove -65 0
forceload remove -59 -16
forceload remove -56 -17
forceload remove -47 0
forceload remove -35 20
forceload remove -33 -19
forceload remove 8 -22
forceload remove -9 -22
forceload remove 1 -16
forceload remove 24 4
forceload remove -22 5
forceload remove 13 -6
forceload remove -15 -7
forceload remove -1 23
forceload remove 5 121
forceload remove -6 125
forceload remove 9 128
function rosepine:terrain/termine
