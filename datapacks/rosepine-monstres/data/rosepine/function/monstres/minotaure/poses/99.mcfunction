# Minotaure, animation « idle », pose 11
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8415f,-1.62839f,1.234f],left_rotation:[-0.3122f,0.0382f,-0.0576f,0.9475f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
