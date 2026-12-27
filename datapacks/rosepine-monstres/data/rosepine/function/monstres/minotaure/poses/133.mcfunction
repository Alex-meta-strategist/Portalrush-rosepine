# Minotaure, animation « sonne », pose 21
scoreboard players set @s moteur.pose 134
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0611f,-1.89765f,0.3598f],left_rotation:[-0.1686f,0.0992f,-0.1286f,0.9722f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.151f,-1.82045f,0.0815f],left_rotation:[-0.1252f,-0.0308f,0.1706f,0.9769f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0122f,-2.36235f,0.5012f],left_rotation:[-0.1882f,-0.0005f,0.0048f,0.9821f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0983f,-2.25595f,-0.2529f],left_rotation:[-0.1259f,0.0116f,0.0836f,0.9885f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
