# Méduse, animation « death », pose 13
scoreboard players set @s moteur.pose 65
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.2264f,-0.90335f,0.6853f],left_rotation:[0.3755f,-0.1883f,0.0418f,0.9065f],scale:[0.782f,0.782f,0.782f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.8417f,-0.03345f,0.6555f],left_rotation:[-0.2094f,-0.4439f,0.0767f,0.8679f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6043f,-0.50315f,0.9812f],left_rotation:[0.1342f,0.3124f,-0.4725f,0.8131f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0763f,-0.02425f,1.327f],left_rotation:[0.1696f,-0.111f,-0.1479f,0.968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6758f,-0.46705f,0.3946f],left_rotation:[0.2843f,-0.244f,0.7248f,0.5782f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os25] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.467f,-1.12835f,0.4983f],left_rotation:[-0.7437f,0.1987f,-0.1965f,0.6073f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.554 ~ #minecraft:air run tp @s ~ ~-0.5 ~
