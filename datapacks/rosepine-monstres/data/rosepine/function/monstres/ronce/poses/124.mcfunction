# Ronce, animation « walk », pose 15
scoreboard players set @s moteur.pose 125
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0335f,-0.58454f,0.206f],left_rotation:[-0.0067f,-0.0467f,-0.0534f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0081f,-0.24504f,0.8011f],left_rotation:[-0.1245f,-0.0402f,-0.0584f,0.9897f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3935f,-0.55244f,0.7723f],left_rotation:[-0.1304f,-0.1119f,0.6587f,0.7325f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0667f,-0.98224f,0.8743f],left_rotation:[-0.0805f,-0.1508f,0.9824f,0.0748f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.3129f,-0.62704f,0.8374f],left_rotation:[-0.0644f,0.0649f,-0.7411f,0.6651f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
