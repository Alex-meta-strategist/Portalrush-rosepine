# Minotaure, animation « idle », pose 8
scoreboard players set @s moteur.pose 97
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.0868f,-0.64012f,0.9929f],left_rotation:[0.0268f,0.0553f,0.0048f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.8598f,-1.58302f,0.6872f],left_rotation:[-0.3903f,0.0502f,-0.059f,0.9174f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
