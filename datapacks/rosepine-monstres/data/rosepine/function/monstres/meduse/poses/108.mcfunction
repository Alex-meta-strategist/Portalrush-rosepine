# Méduse, animation « idle », pose 9
scoreboard players set @s moteur.pose 109
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.7116f,-1.967f,0.6199f],left_rotation:[-0.4638f,-0.0581f,0.097f,0.8787f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os35] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[1.3947f,-4.0473f,1.1271f],left_rotation:[0f,0.9097f,0f,0.4152f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os36] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.8422f,-4.1598f,1.4549f],left_rotation:[0f,0.8035f,0f,0.5953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os37] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.1602f,-4.1473f,1.5475f],left_rotation:[0f,0.6995f,0f,0.7146f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
