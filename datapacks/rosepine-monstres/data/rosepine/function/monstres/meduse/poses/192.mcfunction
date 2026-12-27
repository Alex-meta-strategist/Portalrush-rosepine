# Méduse, animation « tir », pose 6
scoreboard players set @s moteur.pose 193
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1745f,0.07415f,0.1795f],left_rotation:[0.2091f,-0.0593f,-0.0894f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4555f,0.25105f,0.0245f],left_rotation:[-0.4168f,-0.1984f,0.247f,0.852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3481f,-0.26955f,-0.1813f],left_rotation:[-0.0455f,0.0013f,0.5804f,0.813f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6918f,-0.21045f,-0.382f],left_rotation:[-0.5242f,-0.3924f,0.473f,0.5895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6566f,-0.75085f,-0.5483f],left_rotation:[-0.7027f,0.0521f,-0.7032f,-0.0947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
