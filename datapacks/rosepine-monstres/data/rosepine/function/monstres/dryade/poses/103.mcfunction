# Dryade, animation « seve », pose 15
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0044f,-0.05875f,0.0445f],left_rotation:[-0.0072f,-0.0011f,0.0019f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0022f,-1.11995f,-0.1972f],left_rotation:[-0.0766f,0f,0.0018f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4137f,-0.59725f,0.1496f],left_rotation:[-0.5412f,0.0817f,-0.2416f,0.8013f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5653f,-0.58385f,0.8514f],left_rotation:[-0.7072f,0.1358f,-0.2135f,0.6602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3984f,-0.60335f,0.1899f],left_rotation:[-0.5325f,-0.1259f,0.231f,0.8045f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.505f,-0.63605f,0.9312f],left_rotation:[-0.6722f,-0.1671f,0.202f,0.6924f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
