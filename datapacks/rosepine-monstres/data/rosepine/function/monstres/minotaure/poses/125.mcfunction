# Minotaure, animation « sonne », pose 13
scoreboard players set @s moteur.pose 126
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.1022f,-2.01503f,0.1603f],left_rotation:[-0.0396f,-0.1509f,0.1343f,0.9786f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0951f,-2.41763f,0.5739f],left_rotation:[-0.3924f,0.0168f,-0.0396f,0.9188f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1348f,-2.59963f,-0.4675f],left_rotation:[0f,0f,-0.0513f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
