# Minotaure, animation « sonne », pose 7
scoreboard players set @s moteur.pose 120
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.9516f,-2.27509f,0.8622f],left_rotation:[-0.1715f,0.1915f,-0.12f,0.9589f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2482f,-2.26309f,0.0033f],left_rotation:[-0.3493f,0.04f,-0.1074f,0.93f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3767f,-2.88499f,-0.1127f],left_rotation:[-0.0018f,0.0004f,-0.001f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3736f,-2.88359f,0.2398f],left_rotation:[-0.0003f,0f,-0.0007f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
