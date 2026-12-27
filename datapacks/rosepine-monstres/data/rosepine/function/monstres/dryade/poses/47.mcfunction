# Dryade, animation « gifle », pose 10
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0083f,-1.12232f,-0.1746f],left_rotation:[-0.0452f,-0.0012f,-0.0271f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.5296f,-1.24902f,0.3333f],left_rotation:[-0.3557f,0.0476f,-0.1122f,0.9266f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.5675f,-1.28912f,0.2402f],left_rotation:[-0.2563f,-0.0407f,0.1331f,0.9565f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.1375f,-1.48382f,0.077f],left_rotation:[-0.21f,0f,0f,0.9777f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.1375f,-1.87722f,0.0983f],left_rotation:[0.2169f,0f,0f,0.9762f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.57692f,0.3011f],left_rotation:[-0.1581f,0f,0f,0.9874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
