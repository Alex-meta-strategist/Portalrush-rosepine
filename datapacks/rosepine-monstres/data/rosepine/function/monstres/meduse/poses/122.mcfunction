# Méduse, animation « idle », pose 23
scoreboard players set @s moteur.pose 123
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.1877f,0.07464f,-0.0556f],left_rotation:[0.0104f,0.0076f,-0.2045f,0.9788f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5247f,0.45034f,0.0224f],left_rotation:[-0.3696f,0.0247f,0.2603f,0.8916f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.8733f,-0.28846f,-0.2433f],left_rotation:[-0.4692f,-0.4883f,0.476f,0.5611f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4341f,-0.27486f,-0.7049f],left_rotation:[-0.789f,-0.44f,0.1975f,0.3806f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.6828f,-1.92556f,0.581f],left_rotation:[-0.5252f,0.073f,-0.069f,0.8451f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
