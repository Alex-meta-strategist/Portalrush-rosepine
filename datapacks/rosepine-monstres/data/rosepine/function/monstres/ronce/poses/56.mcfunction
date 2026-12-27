# Ronce, animation « idle », pose 19
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0824f,-0.92303f,0.7143f],left_rotation:[0.0025f,-0.1063f,0.9943f,0.0022f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-1.0463f,-0.95743f,0.2275f],left_rotation:[0.5689f,-0.0143f,0.0056f,0.8223f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
