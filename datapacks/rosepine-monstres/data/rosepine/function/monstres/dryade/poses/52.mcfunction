# Dryade, animation « idle », pose 4
scoreboard players set @s moteur.pose 53
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.5329f,-1.28397f,0.3224f],left_rotation:[-0.3224f,0.0565f,-0.1176f,0.9376f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
