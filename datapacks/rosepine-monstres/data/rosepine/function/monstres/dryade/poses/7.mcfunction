# Dryade, animation « cast », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1228f,-0.10602f,-0.4392f],left_rotation:[-0.2499f,-0.0301f,-0.0529f,0.9663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.079f,-0.57372f,-0.531f],left_rotation:[-0.272f,-0.032f,-0.0685f,0.9593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.003f,-1.21212f,-0.2489f],left_rotation:[-0.1695f,-0.0345f,-0.0498f,0.9837f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2636f,-0.38102f,-0.2846f],left_rotation:[-0.9334f,0.0568f,-0.2571f,0.2439f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1409f,0.20748f,-0.2804f],left_rotation:[-0.9426f,0.1714f,-0.1981f,-0.207f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.0018f,0.34598f,-0.5233f],left_rotation:[-0.9663f,0.1185f,-0.1921f,-0.1235f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1328f,-0.26422f,0.4856f],left_rotation:[-0.9414f,-0.138f,-0.1391f,0.2745f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
