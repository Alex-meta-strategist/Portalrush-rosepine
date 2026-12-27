# Dryade, animation « walk », pose 3
scoreboard players set @s moteur.pose 110
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4466f,-1.17169f,0.529f],left_rotation:[-0.5283f,0.0918f,-0.0871f,0.8396f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6115f,-1.35909f,0.0901f],left_rotation:[-0.1386f,-0.0203f,0.1368f,0.9806f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1056f,-1.40259f,0.1886f],left_rotation:[-0.5374f,0.0479f,-0.016f,0.8418f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1448f,-1.75439f,0.041f],left_rotation:[0.6452f,-0.0374f,-0.0223f,0.7628f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1425f,-1.87409f,-0.0812f],left_rotation:[0.0731f,0.0019f,-0.0017f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
