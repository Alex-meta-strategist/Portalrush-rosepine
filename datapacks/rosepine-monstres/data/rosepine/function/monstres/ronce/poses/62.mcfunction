# Ronce, animation « idle », pose 25
scoreboard players set @s moteur.pose 63
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0452f,-0.99577f,0.3116f],left_rotation:[0.608f,0.006f,0.0176f,0.7937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
