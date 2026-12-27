# Méduse, animation « appel », pose 9
scoreboard players set @s moteur.pose 10
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3693f,0.0984f,-0.722f],left_rotation:[-0.2265f,0.1317f,0.314f,0.9126f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.214f,0.0525f,-1.1098f],left_rotation:[-0.333f,-0.0346f,-0.1134f,0.9354f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3368f,0.1467f,-1.6037f],left_rotation:[-0.8341f,-0.0003f,0.1377f,0.5342f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.859f,-0.2467f,-1.0078f],left_rotation:[-0.5937f,-0.1856f,0.6022f,0.5005f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2447f,-0.7289f,-1.4684f],left_rotation:[-0.9651f,0.204f,-0.162f,0.0248f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1893f,0.055f,-0.7241f],left_rotation:[-0.9734f,-0.1363f,0.0765f,0.1673f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
