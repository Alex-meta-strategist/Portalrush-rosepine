# Dryade, animation « death », pose 15
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0068f,-1.87987f,1.4549f],left_rotation:[0.6076f,-0.275f,-0.2834f,0.6891f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2003f,-1.74867f,1.067f],left_rotation:[0.5573f,-0.2876f,-0.2646f,0.7326f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1292f,-1.85607f,0.3741f],left_rotation:[0.626f,-0.2254f,-0.3317f,0.6688f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1765f,-2.00167f,-0.3351f],left_rotation:[0.8781f,-0.0318f,-0.0501f,0.4747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.175f,-1.98267f,-0.5495f],left_rotation:[0.6428f,0f,0f,0.766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1609f,-2.00327f,-0.3436f],left_rotation:[0.8822f,-0.0438f,0.0044f,0.4688f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1749f,-1.98267f,-0.5563f],left_rotation:[0.6428f,0f,-0.0001f,0.7661f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #minecraft:air run tp @s ~ ~-0.5 ~
