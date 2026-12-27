# Méduse, animation « death », pose 27
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os33] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[1.6888f,-3.98731f,-0.2499f],left_rotation:[0f,-0.9613f,0f,0.2756f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os34] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[1.8728f,-4.01701f,0.4616f],left_rotation:[0f,-0.9976f,0f,-0.0698f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os35] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[1.5915f,-4.04671f,1.081f],left_rotation:[0f,0.9205f,0f,0.3907f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os36] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[1.0489f,-4.15921f,1.4095f],left_rotation:[0f,0.788f,0f,0.6157f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os37] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.3641f,-4.14671f,1.4557f],left_rotation:[0f,0.6691f,0f,0.7431f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.554 ~ #minecraft:air run tp @s ~ ~-0.5 ~
