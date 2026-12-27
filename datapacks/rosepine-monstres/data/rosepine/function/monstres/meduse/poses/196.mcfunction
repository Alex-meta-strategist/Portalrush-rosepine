# Méduse, animation « tir », pose 10
scoreboard players set @s moteur.pose 197
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0891f,0.09249f,0.1684f],left_rotation:[0.094f,-0.0461f,-0.0852f,0.9908f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4313f,0.25109f,0.0921f],left_rotation:[-0.4169f,-0.1467f,0.2519f,0.8609f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3653f,0.43399f,-0.2987f],left_rotation:[-0.5387f,-0.0469f,0.2169f,0.8128f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4223f,-0.29131f,-0.1905f],left_rotation:[-0.1326f,-0.0788f,0.6022f,0.7833f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7721f,-0.18691f,-0.3767f],left_rotation:[-0.357f,-0.3912f,0.4994f,0.6857f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2686f,-0.44211f,-0.8154f],left_rotation:[-0.9048f,0.424f,-0.0332f,0.0216f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
