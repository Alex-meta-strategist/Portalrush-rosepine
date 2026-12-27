# Ronce, animation « idle », pose 15
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.9434f,-1.49237f,-0.2909f],left_rotation:[0.0101f,-0.0524f,0.1503f,0.9872f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.1266f,-0.86667f,-0.1003f],left_rotation:[0.3518f,-0.0433f,0.0306f,0.9346f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[1.1672f,-1.12807f,0.396f],left_rotation:[0.6244f,-0.0729f,-0.0797f,0.7736f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
