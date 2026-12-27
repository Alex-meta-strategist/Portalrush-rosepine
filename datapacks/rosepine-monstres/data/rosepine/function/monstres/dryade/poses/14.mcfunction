# Dryade, animation « cast », pose 14
scoreboard players set @s moteur.pose 15
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0043f,-0.78535f,0.0141f],left_rotation:[0.0175f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0035f,-0.43865f,-0.2351f],left_rotation:[-0.0349f,0.0001f,0.0046f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0007f,-1.12935f,-0.0893f],left_rotation:[-0.1336f,0.0036f,-0.024f,0.9907f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2854f,-0.76525f,0.4131f],left_rotation:[-0.3822f,0.1309f,0.0171f,0.9146f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1922f,-1.11875f,0.9272f],left_rotation:[-0.522f,0.1233f,0.0377f,0.8431f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.591f,-1.38585f,-0.0694f],left_rotation:[-0.0043f,0.0796f,0.1507f,0.9854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
