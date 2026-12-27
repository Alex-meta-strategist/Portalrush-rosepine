# Minotaure, animation « walk », pose 9
scoreboard players set @s moteur.pose 165
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.0451f,-0.74954f,0.2058f],left_rotation:[0.1478f,0.0052f,-0.0008f,0.989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9668f,-1.86044f,0.2335f],left_rotation:[-0.1456f,-0.002f,-0.076f,0.9864f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0199f,-2.11714f,0.7741f],left_rotation:[-0.0938f,-0.006f,-0.0758f,0.9927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3246f,-2.60894f,0.0778f],left_rotation:[0.2366f,0.0014f,0.0277f,0.9712f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3129f,-2.88604f,0.0361f],left_rotation:[0.0054f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.314f,-2.76584f,-0.4325f],left_rotation:[0.2166f,-0.0028f,0.0001f,0.9763f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
