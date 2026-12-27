# Ronce, animation « death », pose 20
scoreboard players set @s moteur.pose 21
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1396f,-1.76989f,1.7271f],left_rotation:[0.3899f,-0.0636f,-0.1644f,0.9038f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0285f,-2.03169f,2.2706f],left_rotation:[0.452f,-0.0749f,-0.1596f,0.8744f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2269f,-2.09529f,2.1172f],left_rotation:[0.2828f,-0.2834f,0.5439f,0.7374f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.1771f,-2.24469f,2.1115f],left_rotation:[0.3564f,0.1774f,-0.7696f,0.4992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.894 ~ #minecraft:air run tp @s ~ ~-0.5 ~
