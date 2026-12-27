# Méduse, animation « idle », pose 11
scoreboard players set @s moteur.pose 111
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.5574f,0.22042f,0.3694f],left_rotation:[-0.2201f,-0.1532f,0.2786f,0.9222f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3089f,-0.30328f,-0.7904f],left_rotation:[-0.8987f,0.2344f,-0.0994f,0.3571f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
