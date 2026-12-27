# Minotaure, animation « idle », pose 10
scoreboard players set @s moteur.pose 99
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.0592f,-0.7083f,1.0192f],left_rotation:[0.0438f,-0.0541f,-0.007f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
