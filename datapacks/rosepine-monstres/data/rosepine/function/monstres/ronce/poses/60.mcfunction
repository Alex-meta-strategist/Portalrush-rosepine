# Ronce, animation « idle », pose 23
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0026f,-2.02089f,-0.1611f],left_rotation:[-0.0846f,0.0004f,-0.0034f,0.9964f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.077f,-0.60229f,0.2758f],left_rotation:[0.017f,-0.0492f,-0.0671f,0.9964f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.0115f,-0.62069f,0.561f],left_rotation:[0.0152f,-0.0428f,-0.0592f,0.9972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0534f,-0.99229f,0.8571f],left_rotation:[-0.058f,-0.1587f,0.9838f,0.0597f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.6182f,-2.13549f,-0.1156f],left_rotation:[-0.1309f,-0.0368f,0.2681f,0.9537f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.6089f,-2.13059f,-0.1179f],left_rotation:[-0.1334f,0.0412f,-0.2922f,0.9461f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
