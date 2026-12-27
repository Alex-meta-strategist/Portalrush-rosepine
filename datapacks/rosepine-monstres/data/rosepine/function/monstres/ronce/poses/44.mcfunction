# Ronce, animation « idle », pose 7
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.4014f,-0.83335f,0.518f],left_rotation:[0.7666f,-0.1198f,-0.2037f,0.5971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
