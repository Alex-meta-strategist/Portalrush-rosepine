# Ronce, animation « idle », pose 18
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.0803f,-1.22314f,-0.2061f],left_rotation:[0.0748f,0.0031f,0.0351f,0.9966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.1041f,-0.25964f,0.7019f],left_rotation:[-0.0981f,0.0179f,0.0159f,0.9949f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.43f,-0.60314f,0.7122f],left_rotation:[-0.056f,-0.0637f,0.7143f,0.6947f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.2441f,-0.58464f,0.6862f],left_rotation:[-0.0887f,0.0926f,-0.691f,0.7114f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[1.1126f,-1.23864f,0.9995f],left_rotation:[0.8958f,-0.1003f,0.0348f,0.4315f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
