# Ronce, animation « walk », pose 6
scoreboard players set @s moteur.pose 116
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1226f,-0.62103f,0.3636f],left_rotation:[0.0337f,0.0883f,0.1108f,0.9893f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.1067f,-0.31903f,0.9877f],left_rotation:[-0.1059f,0.0724f,0.1217f,0.9842f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3825f,-0.75353f,1.0187f],left_rotation:[-0.0058f,-0.075f,0.7754f,0.627f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0485f,-1.03113f,0.9271f],left_rotation:[0.1033f,-0.1808f,0.9733f,-0.0969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3262f,-0.59003f,0.8956f],left_rotation:[-0.155f,0.1793f,-0.6013f,0.7631f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.4448f,-0.48513f,0.4576f],left_rotation:[0.5175f,0.0636f,0.1f,0.8474f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
