# Méduse, animation « walk », pose 8
scoreboard players set @s moteur.pose 214
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3664f,-0.27314f,0.7929f],left_rotation:[0.2864f,0.0578f,0.2758f,0.9157f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.5822f,0.02736f,0.9961f],left_rotation:[-0.0157f,0.0583f,0.3357f,0.94f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8761f,-0.28324f,0.1552f],left_rotation:[-0.386f,0.3497f,-0.5292f,0.6699f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5622f,-0.47664f,0.3447f],left_rotation:[-0.0644f,-0.1374f,0.6883f,0.7094f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2094f,-0.32044f,-0.3309f],left_rotation:[-0.8823f,0.4422f,0.0251f,0.1593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os32] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0608f,-3.98934f,-1.6231f],left_rotation:[0f,-0.0623f,0f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
