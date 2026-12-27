# Ronce, animation « idle », pose 22
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.028f,-1.2178f,-0.1109f],left_rotation:[0.1427f,-0.0085f,-0.0287f,0.9893f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.04f,-0.2813f,0.8824f],left_rotation:[-0.1121f,-0.0405f,-0.0726f,0.9902f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.3598f,-0.5829f,0.8349f],left_rotation:[-0.1251f,-0.1349f,0.6449f,0.7418f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.3552f,-0.6799f,0.9035f],left_rotation:[-0.0512f,0.087f,-0.7473f,0.6568f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.9216f,-1.4812f,-0.1112f],left_rotation:[0.1686f,0.025f,-0.1365f,0.9759f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
