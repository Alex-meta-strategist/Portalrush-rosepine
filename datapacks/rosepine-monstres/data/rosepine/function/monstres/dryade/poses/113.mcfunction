# Dryade, animation « walk », pose 7
scoreboard players set @s moteur.pose 114
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5784f,-1.34445f,0.1927f],left_rotation:[-0.2419f,0.0269f,-0.1175f,0.9628f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5421f,-1.28545f,0.2347f],left_rotation:[-0.2829f,-0.0472f,0.1328f,0.9487f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1075f,-1.43405f,0.1538f],left_rotation:[-0.4233f,-0.0224f,0.0287f,0.9052f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1467f,-1.76775f,-0.0067f],left_rotation:[0.6704f,0.0398f,0.0221f,0.7406f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1369f,-1.88325f,0.1128f],left_rotation:[-0.0061f,0.0007f,-0.0002f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
