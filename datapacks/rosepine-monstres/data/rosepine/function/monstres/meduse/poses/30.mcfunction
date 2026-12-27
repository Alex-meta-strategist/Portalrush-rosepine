# Méduse, animation « aveuglee », pose 9
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0523f,-1.31969f,2.0882f],left_rotation:[0.4566f,0.0611f,0.0879f,0.8832f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.9386f,-0.94529f,1.2089f],left_rotation:[-0.0095f,-0.5896f,0.218f,0.7776f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9241f,-1.46789f,1.1172f],left_rotation:[-0.9413f,-0.3243f,-0.0925f,-0.0116f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.8992f,-1.05609f,0.7796f],left_rotation:[-0.8747f,0.2694f,0.1964f,0.3518f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
