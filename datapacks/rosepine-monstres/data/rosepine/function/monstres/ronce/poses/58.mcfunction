# Ronce, animation « idle », pose 21
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.9254f,-1.46451f,-0.1254f],left_rotation:[0.1457f,-0.0211f,0.1324f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.0404f,-0.98191f,1.0202f],left_rotation:[0.7947f,-0.0409f,0.059f,0.6028f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
