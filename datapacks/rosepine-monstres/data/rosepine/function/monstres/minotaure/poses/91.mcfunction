# Minotaure, animation « idle », pose 3
scoreboard players set @s moteur.pose 92
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.0706f,-0.70457f,1.021f],left_rotation:[0.0418f,0.0597f,0.0075f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.9041f,-1.64917f,1.1942f],left_rotation:[-0.3026f,0.0223f,-0.0648f,0.9506f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.9665f,-1.68207f,0.5285f],left_rotation:[-0.3119f,-0.0482f,0.0926f,0.9444f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
