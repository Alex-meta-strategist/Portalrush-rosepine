# Méduse, animation « aveuglee », pose 11
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9183f,-1.43397f,1.0801f],left_rotation:[-0.9442f,-0.3094f,-0.1111f,-0.0201f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
