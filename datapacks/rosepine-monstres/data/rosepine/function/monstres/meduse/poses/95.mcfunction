# Méduse, animation « griffes », pose 12
scoreboard players set @s moteur.pose 96
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.444f,0.05417f,1.6255f],left_rotation:[-0.256f,-0.1399f,-0.0612f,0.9545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0321f,0.14867f,1.1071f],left_rotation:[-0.5179f,0.0804f,-0.124f,0.8426f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4799f,-0.53873f,0.2983f],left_rotation:[-0.7473f,-0.5748f,0.0558f,0.3287f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2365f,-2.49713f,1.2453f],left_rotation:[0.2734f,-0.1636f,-0.1893f,0.9288f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os33] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.7535f,-3.98803f,-0.3804f],left_rotation:[0f,-0.9346f,0f,0.3557f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
