# Minotaure, animation « walk », pose 3
scoreboard players set @s moteur.pose 159
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8051f,-1.6274f,0.8777f],left_rotation:[-0.458f,0.0706f,-0.0487f,0.8848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.678f,-1.4216f,1.5674f],left_rotation:[-0.4639f,0.0835f,-0.0408f,0.881f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.024f,-1.829f,0.2146f],left_rotation:[-0.1534f,-0.0144f,0.0989f,0.9831f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3245f,-2.6192f,-0.0272f],left_rotation:[0.2766f,0.0091f,-0.0271f,0.9606f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3117f,-2.8861f,-0.084f],left_rotation:[0.0006f,-0.001f,-0.0006f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
