# Ronce, animation « idle », pose 13
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.2658f,-0.52729f,0.4093f],left_rotation:[0.6278f,0.0123f,0.0201f,0.778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
