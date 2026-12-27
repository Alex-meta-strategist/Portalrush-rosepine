# Minotaure, animation « sonne », pose 18
scoreboard players set @s moteur.pose 131
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.04f,-1.98578f,-0.1186f],left_rotation:[0f,0f,0.0288f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3539f,-2.66798f,0.018f],left_rotation:[0.4393f,-0.0288f,-0.0589f,0.896f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3565f,-2.13968f,0.0601f],left_rotation:[-0.4678f,-0.0037f,0.0076f,0.8838f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3646f,-2.59968f,0.2465f],left_rotation:[0.1956f,0.0017f,0.0083f,0.9806f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0274f,-2.38948f,-0.2963f],left_rotation:[-0.1781f,-0.013f,-0.01f,0.9839f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
