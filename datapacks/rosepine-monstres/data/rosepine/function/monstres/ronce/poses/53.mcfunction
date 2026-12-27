# Ronce, animation « idle », pose 16
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.0432f,-1.02046f,0.7803f],left_rotation:[0.0869f,-0.1744f,0.9786f,-0.0669f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
