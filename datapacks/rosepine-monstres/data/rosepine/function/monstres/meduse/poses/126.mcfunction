# Méduse, animation « idle », pose 27
scoreboard players set @s moteur.pose 127
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.3869f,-0.09812f,0.3092f],left_rotation:[0.1066f,0.0187f,0.2298f,0.9672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.3f,-0.36422f,-0.434f],left_rotation:[-0.581f,-0.2615f,0.3256f,0.6986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.7034f,-1.93812f,0.6182f],left_rotation:[-0.4639f,-0.0724f,0.1107f,0.876f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os34] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[2.0138f,-4.01742f,0.3694f],left_rotation:[0f,1f,0f,0.001f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
