# Minotaure, animation « sonne », pose 17
scoreboard players set @s moteur.pose 130
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.126f,-2.00939f,0.2809f],left_rotation:[-0.0899f,0.1388f,-0.1529f,0.9743f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.1157f,-2.24269f,0.746f],left_rotation:[-0.1271f,0.136f,-0.156f,0.9701f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.2354f,-1.83299f,-0.2132f],left_rotation:[-0.0072f,0.0024f,0.2131f,0.977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0745f,-2.43499f,0.5572f],left_rotation:[-0.3741f,-0.0125f,0.0305f,0.9268f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
