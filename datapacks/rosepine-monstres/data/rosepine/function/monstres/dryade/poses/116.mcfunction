# Dryade, animation « walk », pose 10
scoreboard players set @s moteur.pose 108
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1293f,-1.52762f,0.1417f],left_rotation:[-0.3688f,-0.0486f,0.0013f,0.9282f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1304f,-1.90362f,0.3137f],left_rotation:[-0.0104f,-0.046f,0.0216f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0368f,-1.61852f,0.3772f],left_rotation:[-0.2788f,-0.0431f,-0.0142f,0.9593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
