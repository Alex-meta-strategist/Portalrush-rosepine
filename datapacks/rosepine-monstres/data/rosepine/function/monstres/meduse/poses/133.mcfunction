# Méduse, animation « idle », pose 34
scoreboard players set @s moteur.pose 134
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4892f,0.21875f,0.5084f],left_rotation:[-0.3002f,0.0483f,-0.2768f,0.9116f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os36] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2697f,-4.15955f,1.3464f],left_rotation:[0f,0.7757f,0f,0.6311f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
