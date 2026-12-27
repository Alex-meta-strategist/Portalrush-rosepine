# Minotaure, animation « sonne », pose 9
scoreboard players set @s moteur.pose 122
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.771f,-1.10777f,0.3057f],left_rotation:[0.0722f,0.1533f,-0.1595f,0.9726f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8628f,-0.78977f,-0.0748f],left_rotation:[0.2034f,0.108f,0.2241f,0.947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
