# Ronce, animation « idle », pose 20
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.0625f,-0.57112f,0.1103f],left_rotation:[-0.004f,0.0024f,-0.0022f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-1.0286f,-1.14432f,0.8625f],left_rotation:[0.9416f,0.0104f,0.0366f,0.3346f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[1.0609f,-1.02562f,0.3932f],left_rotation:[0.5569f,-0.0238f,-0.0094f,0.8302f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
