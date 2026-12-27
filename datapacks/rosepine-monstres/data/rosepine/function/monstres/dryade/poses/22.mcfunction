# Dryade, animation « death », pose 5
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0034f,-0.96227f,-0.1089f],left_rotation:[-0.0191f,0.0346f,-0.0006f,0.9992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0018f,-0.23987f,-0.1354f],left_rotation:[-0.0569f,-0.0104f,-0.0012f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0015f,-0.64567f,-0.4039f],left_rotation:[-0.0736f,-0.011f,-0.0083f,0.9972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0052f,-1.32807f,-0.2486f],left_rotation:[-0.144f,-0.0025f,0.0153f,0.9895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6773f,-1.29107f,0.36f],left_rotation:[-0.4268f,0.1386f,-0.2324f,0.8629f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4323f,-1.09887f,0.0848f],left_rotation:[0.0463f,-0.0532f,0.2181f,0.9734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.797f,-1.27197f,0.2565f],left_rotation:[-0.3645f,-0.0806f,0.3037f,0.8766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1375f,-1.96827f,-0.363f],left_rotation:[0.5115f,0f,0f,0.8593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.479 ~ #minecraft:air run tp @s ~ ~-0.5 ~
