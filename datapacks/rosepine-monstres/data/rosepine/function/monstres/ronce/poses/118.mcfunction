# Ronce, animation « walk », pose 9
scoreboard players set @s moteur.pose 119
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.2319f,-0.6311f,0.3369f],left_rotation:[0.0769f,0.1141f,0.1227f,0.9829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1833f,-0.377f,0.982f],left_rotation:[-0.0667f,0.0951f,0.1379f,0.9836f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4421f,-0.8198f,0.9915f],left_rotation:[0.0487f,-0.0832f,0.7777f,0.6212f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0218f,-1.067f,0.8538f],left_rotation:[0.1294f,-0.2058f,0.9641f,-0.1065f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.2291f,-0.636f,0.8454f],left_rotation:[-0.1238f,0.2099f,-0.5865f,0.7724f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
