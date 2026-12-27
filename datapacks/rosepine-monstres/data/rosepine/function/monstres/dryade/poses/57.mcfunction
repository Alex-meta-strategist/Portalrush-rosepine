# Dryade, animation « idle », pose 9
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.0041f,-0.09312f,0.0526f],left_rotation:[0.0026f,-0.0265f,-0.0009f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0144f,-1.14402f,-0.2726f],left_rotation:[0.0133f,-0.0407f,-0.0111f,0.999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
