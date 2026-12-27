# Méduse, animation « death », pose 28
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.003f,-3.8015f,0.5357f],left_rotation:[0.6123f,-0.0644f,-0.0824f,0.7837f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os29] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.062f,-3.5176f,0.3652f],left_rotation:[0.5755f,-0.0597f,-0.0863f,0.8111f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-4.554 ~ #minecraft:air run tp @s ~ ~-0.5 ~
