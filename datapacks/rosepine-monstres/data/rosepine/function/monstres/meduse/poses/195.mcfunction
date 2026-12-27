# Méduse, animation « tir », pose 9
scoreboard players set @s moteur.pose 196
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0132f,-1.49112f,-0.0071f],left_rotation:[-0.0174f,-0.5168f,-0.0105f,0.8559f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5252f,0.26338f,0.4112f],left_rotation:[-0.0569f,0.0522f,-0.1798f,0.9807f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2859f,0.51588f,0.2279f],left_rotation:[-0.1653f,-0.0487f,-0.1315f,0.9762f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6154f,-0.78502f,-0.5416f],left_rotation:[-0.6947f,0.0647f,-0.7106f,-0.0907f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os25] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0734f,-1.18772f,0.5611f],left_rotation:[-0.597f,-0.3417f,-0.3902f,0.612f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os26] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6018f,-1.10712f,0.8647f],left_rotation:[-0.6074f,-0.3433f,-0.4183f,0.5815f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os27] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6583f,-1.10162f,0.8909f],left_rotation:[-0.0183f,-0.5386f,-0.053f,0.8407f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
