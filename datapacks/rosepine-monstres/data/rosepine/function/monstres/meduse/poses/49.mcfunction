# Méduse, animation « aveuglee », pose 28
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-1.4931f,0.0554f],left_rotation:[0.0349f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5401f,0.2428f,0.3826f],left_rotation:[-0.3539f,0.115f,-0.239f,0.8969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7096f,-2.0285f,0.5227f],left_rotation:[-0.4328f,0.0782f,-0.1014f,0.8923f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os25] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.5822f,-1.4041f,0.1536f],left_rotation:[-0.1894f,-0.0315f,0.1177f,0.9743f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.678f,-1.9465f,0.6695f],left_rotation:[-0.4829f,-0.081f,0.0953f,0.8667f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.715f,-2.1114f,0.6937f],left_rotation:[-0.0195f,-0.0268f,0.1222f,0.9919f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
