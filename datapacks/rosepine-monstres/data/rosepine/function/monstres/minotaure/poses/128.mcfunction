# Minotaure, animation « sonne », pose 16
scoreboard players set @s moteur.pose 129
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0057f,-1.0012f,0.0591f],left_rotation:[0.1559f,0.0542f,0.017f,0.9861f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0445f,-1.272f,0.8774f],left_rotation:[0.3263f,-0.0214f,0.0608f,0.9431f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8137f,-1.06f,0.2161f],left_rotation:[0.0884f,0.0951f,-0.1813f,0.9748f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.4371f,-2.171f,0.4452f],left_rotation:[0.0043f,0.0006f,-0.229f,0.9734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.8651f,-0.8509f,0.0557f],left_rotation:[0.1962f,0.0305f,0.2035f,0.9587f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0643f,-2.6017f,-0.4675f],left_rotation:[0f,0f,0.0253f,0.9997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
