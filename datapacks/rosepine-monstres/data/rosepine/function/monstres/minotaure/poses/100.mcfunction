# Minotaure, animation « idle », pose 12
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.9119f,-1.69328f,0.5712f],left_rotation:[-0.3071f,0.0362f,-0.0697f,0.9484f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.9631f,-1.68738f,0.5309f],left_rotation:[-0.308f,-0.0501f,0.092f,0.9456f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
