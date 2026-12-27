# Ronce, animation « fouet », pose 6
scoreboard players set @s moteur.pose 29
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5793f,-1.70091f,-0.7909f],left_rotation:[-0.5362f,-0.0462f,0.0722f,0.8397f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6449f,-1.20801f,-2.0739f],left_rotation:[-0.4945f,-0.0426f,0.0744f,0.8649f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
