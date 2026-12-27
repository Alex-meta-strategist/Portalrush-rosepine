# Ronce, animation « fouet », pose 13
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6528f,-2.08634f,-0.1133f],left_rotation:[-0.1312f,-0.0095f,0.2844f,0.9496f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0281f,-1.32154f,-0.1347f],left_rotation:[0.0838f,0.021f,0.1719f,0.9813f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1868f,-0.70674f,0.2254f],left_rotation:[0.4536f,0.0589f,0.0518f,0.8877f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1502f,-0.57134f,0.8284f],left_rotation:[0.7859f,0.0711f,0.0214f,0.6138f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
