# Minotaure, animation « cleave », pose 16
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.8921f,-1.63565f,1.2234f],left_rotation:[-0.2998f,0.035f,-0.0702f,0.9508f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3125f,-2.02555f,0.1006f],left_rotation:[-0.2055f,0f,0f,0.9787f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3125f,-2.03025f,0.0891f],left_rotation:[-0.1812f,0f,0f,0.9834f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3125f,-2.88325f,0.0375f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-2.33075f,0.4877f],left_rotation:[-0.1546f,0f,0f,0.988f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.001f,-2.13585f,-0.1104f],left_rotation:[-0.2039f,0.0001f,0.001f,0.979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
