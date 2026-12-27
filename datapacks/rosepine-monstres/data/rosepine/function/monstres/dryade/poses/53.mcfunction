# Dryade, animation « idle », pose 5
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.014f,-0.08536f,0.0704f],left_rotation:[-0.0009f,0.0722f,0.0033f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.0297f,-1.13666f,-0.2408f],left_rotation:[0.0121f,0.0723f,-0.0006f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
