# Méduse, animation « idle », pose 29
scoreboard players set @s moteur.pose 129
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.086f,0.0433f,0.4386f],left_rotation:[0.279f,-0.0315f,0.0672f,0.9574f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.4527f,-0.2883f,0.015f],left_rotation:[-0.0408f,0.0348f,-0.6075f,0.7925f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.7338f,-0.2311f,-0.2936f],left_rotation:[-0.6102f,0.3556f,-0.4665f,0.5325f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.5252f,-0.355f,0.0191f],left_rotation:[-0.0228f,-0.0452f,0.719f,0.6932f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.8985f,-0.3598f,-0.1548f],left_rotation:[-0.4195f,-0.4022f,0.5854f,0.5653f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.7337f,-2.0434f,0.4577f],left_rotation:[-0.3947f,0.0533f,-0.0993f,0.9119f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
