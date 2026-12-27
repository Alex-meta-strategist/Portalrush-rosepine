# Minotaure, animation « death », pose 18
scoreboard players set @s moteur.pose 84
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4411f,-3.20616f,1.6189f],left_rotation:[0.6029f,-0.2728f,-0.2822f,0.6945f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.6727f,-2.39786f,1.7098f],left_rotation:[-0.6542f,0.2057f,0.0688f,0.7246f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.2213f,-2.58686f,2.2807f],left_rotation:[-0.6566f,-0.2871f,-0.3417f,0.608f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.309 ~ #minecraft:air run tp @s ~ ~-0.5 ~
