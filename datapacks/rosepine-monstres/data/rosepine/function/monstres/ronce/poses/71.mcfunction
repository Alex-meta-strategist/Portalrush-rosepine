# Ronce, animation « morsure », pose 8
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0923f,-1.67968f,0.8683f],left_rotation:[0.6755f,-0.0326f,-0.0841f,0.7319f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.199f,-1.68658f,1.5934f],left_rotation:[0.0859f,0.1159f,-0.2064f,0.9678f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3874f,-1.59338f,2.1952f],left_rotation:[0.1099f,0.1098f,-0.2096f,0.9654f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0624f,-1.72458f,2.2285f],left_rotation:[0.1639f,0.0339f,0.5374f,0.8265f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1808f,-2.04128f,2.1329f],left_rotation:[-0.1219f,0.0619f,-0.9696f,-0.203f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5058f,-1.91008f,2.0995f],left_rotation:[-0.0085f,0.1214f,-0.8334f,0.5391f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
