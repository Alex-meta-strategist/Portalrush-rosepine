# Minotaure, animation « sonne », pose 4
scoreboard players set @s moteur.pose 117
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0908f,-1.30092f,0.9307f],left_rotation:[0.3447f,0.039f,-0.12f,0.9302f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3657f,-1.86942f,-0.1276f],left_rotation:[-0.0458f,-0.0222f,-0.2492f,0.9671f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.6154f,-2.22502f,0.3832f],left_rotation:[0.0415f,-0.043f,-0.2459f,0.9675f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0705f,-2.12592f,0.2291f],left_rotation:[-0.0496f,-0.1533f,0.1174f,0.9799f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
