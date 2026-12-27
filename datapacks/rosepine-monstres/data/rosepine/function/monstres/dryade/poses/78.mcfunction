# Dryade, animation « racines », pose 16
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.50051f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-1.08491f,-0.1464f],left_rotation:[-0.106f,0f,0f,0.9944f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1375f,-1.48841f,0.065f],left_rotation:[-0.176f,0f,0f,0.9844f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1375f,-1.88241f,0.059f],left_rotation:[0.2506f,0f,0f,0.9681f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1375f,-2.11541f,0.0375f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.57661f,0.3011f],left_rotation:[-0.1581f,0f,0f,0.9874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.59381f,-0.1938f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
