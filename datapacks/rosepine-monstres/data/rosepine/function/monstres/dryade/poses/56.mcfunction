# Dryade, animation « idle », pose 8
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.4923f,-1.22443f,0.3761f],left_rotation:[-0.3988f,0.0594f,-0.1011f,0.9095f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
