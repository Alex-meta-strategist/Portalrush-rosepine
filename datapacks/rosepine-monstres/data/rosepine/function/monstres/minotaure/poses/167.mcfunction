# Minotaure, animation « walk », pose 12
scoreboard players set @s moteur.pose 168
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.9262f,-1.65121f,0.739f],left_rotation:[-0.3494f,0.057f,-0.0603f,0.9333f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.9257f,-1.65881f,0.54f],left_rotation:[-0.3277f,-0.053f,0.0877f,0.9392f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3092f,-2.61551f,0.154f],left_rotation:[-0.0197f,0.0004f,-0.0019f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.07f,-2.22731f,0.6681f],left_rotation:[-0.3187f,-0.0016f,-0.0163f,0.9477f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
