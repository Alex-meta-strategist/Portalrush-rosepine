# Méduse, animation « idle », pose 33
scoreboard players set @s moteur.pose 133
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4681f,-0.29656f,0.1101f],left_rotation:[0.0221f,-0.0112f,-0.6182f,0.7856f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8993f,-0.37466f,-0.1133f],left_rotation:[-0.386f,-0.3434f,0.6278f,0.5821f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7441f,-2.09246f,0.6374f],left_rotation:[0.0017f,-0.0129f,0.1314f,0.9912f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os37] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5858f,-4.14706f,1.3527f],left_rotation:[0f,0.6402f,0f,0.7682f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
