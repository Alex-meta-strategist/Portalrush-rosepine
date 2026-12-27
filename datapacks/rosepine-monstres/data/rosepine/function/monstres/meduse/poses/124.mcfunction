# Méduse, animation « idle », pose 25
scoreboard players set @s moteur.pose 125
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.4349f,0.29416f,0.1996f],left_rotation:[-0.3544f,0.1593f,-0.1584f,0.9077f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.2037f,-0.26824f,-0.8315f],left_rotation:[-0.824f,0.4239f,-0.13f,0.3527f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os37] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.562f,-4.14714f,1.302f],left_rotation:[0f,0.6484f,0f,0.7613f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
