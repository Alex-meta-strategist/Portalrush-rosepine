# Ronce, animation « morsure », pose 10
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0065f,-1.12706f,-0.0974f],left_rotation:[0.1324f,0.0012f,-0.0018f,0.9912f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0303f,-0.45366f,0.3226f],left_rotation:[0.0397f,-0.0266f,-0.0015f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0152f,-0.18146f,0.9518f],left_rotation:[-0.0608f,-0.0227f,-0.0024f,0.9979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3563f,-0.50866f,0.9066f],left_rotation:[-0.0644f,-0.1148f,0.6965f,0.7054f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0261f,-0.85056f,0.8932f],left_rotation:[0.0304f,0.1399f,-0.9897f,-0.0002f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.315f,-0.52336f,0.9384f],left_rotation:[-0.0216f,0.0829f,-0.7019f,0.7071f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
