# Dryade, animation « walk », pose 6
scoreboard players set @s moteur.pose 113
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.421f,-0.79496f,0.0336f],left_rotation:[0.0737f,-0.0154f,-0.1193f,0.99f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5666f,-1.40806f,-0.0146f],left_rotation:[-0.1176f,-0.0114f,-0.123f,0.9854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3587f,-0.79076f,0.1282f],left_rotation:[-0.0902f,-0.0511f,0.1356f,0.9853f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4294f,-1.19526f,0.6159f],left_rotation:[-0.5435f,-0.1244f,0.084f,0.8258f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.147f,-1.88286f,0.0606f],left_rotation:[0.25f,-0.0006f,0.0301f,0.9678f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1371f,-2.11966f,0.0368f],left_rotation:[0.0092f,0.0003f,0.0001f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
