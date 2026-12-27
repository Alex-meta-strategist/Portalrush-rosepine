# Ronce, animation « idle », pose 3
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.164f,-0.57549f,0.0987f],left_rotation:[0.0112f,-0.0331f,-0.0278f,0.999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.4322f,-0.60359f,0.7137f],left_rotation:[-0.0597f,0.0684f,-0.7129f,0.6954f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
