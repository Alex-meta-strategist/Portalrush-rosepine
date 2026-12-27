# Minotaure, animation « sonne », pose 8
scoreboard players set @s moteur.pose 121
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.1126f,-1.28098f,0.8557f],left_rotation:[0.341f,-0.0411f,0.1277f,0.9305f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0537f,-2.05868f,0.3812f],left_rotation:[-0.0977f,0.1808f,-0.1301f,0.97f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.2622f,-1.77958f,-0.3233f],left_rotation:[0.0019f,0.0468f,0.2352f,0.9708f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0985f,-2.37688f,-0.2619f],left_rotation:[-0.2136f,-0.0212f,0.014f,0.9766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
