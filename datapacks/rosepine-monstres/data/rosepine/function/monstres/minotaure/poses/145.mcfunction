# Minotaure, animation « swing », pose 6
scoreboard players set @s moteur.pose 146
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7337f,-0.76173f,0.5648f],left_rotation:[0.001f,-0.1377f,0.099f,0.9855f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5441f,-0.34963f,-1.0983f],left_rotation:[-0.2065f,-0.1174f,-0.8264f,0.5106f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.8084f,0.01377f,-0.6982f],left_rotation:[-0.1795f,-0.1605f,-0.8191f,0.5207f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9254f,-1.36603f,0.8124f],left_rotation:[-0.4736f,-0.3935f,-0.4406f,0.6532f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
