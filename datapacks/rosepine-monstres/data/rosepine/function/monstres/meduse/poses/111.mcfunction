# Méduse, animation « idle », pose 12
scoreboard players set @s moteur.pose 112
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.6212f,0.21143f,0.3452f],left_rotation:[-0.3673f,0.1376f,-0.2588f,0.8827f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.1402f,0.43673f,0.647f],left_rotation:[0.0049f,0.0831f,-0.0332f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.476f,-0.33187f,0.0445f],left_rotation:[-0.0413f,0.0902f,-0.6839f,0.7228f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.8511f,-0.29227f,-0.1058f],left_rotation:[-0.2998f,0.4136f,-0.5631f,0.6496f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.1358f,-0.32177f,-0.3205f],left_rotation:[-0.5954f,0.2639f,-0.1704f,0.7395f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.36f,-0.28977f,-0.2063f],left_rotation:[-0.4155f,-0.1128f,0.3382f,0.8368f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
