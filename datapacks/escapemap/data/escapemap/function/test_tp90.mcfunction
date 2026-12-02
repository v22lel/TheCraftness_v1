# stand and player coordinates in 1/1000 blocks
execute store result score #ax tp_calc run data get entity @e[tag=test_tp,sort=nearest,limit=1] Pos[0] 1000
execute store result score #az tp_calc run data get entity @e[tag=test_tp,sort=nearest,limit=1] Pos[2] 1000
execute store result score #px tp_calc run data get entity @s Pos[0] 1000
execute store result score #pz tp_calc run data get entity @s Pos[2] 1000

# offset of the player from the stand
scoreboard players operation #dx tp_calc = #px tp_calc
scoreboard players operation #dx tp_calc -= #ax tp_calc
scoreboard players operation #dz tp_calc = #pz tp_calc
scoreboard players operation #dz tp_calc -= #az tp_calc

# new position = destination pivot + rotated offset: (dx, dz) -> (dz, -dx)
scoreboard players operation #nx tp_calc = #ax tp_calc
scoreboard players operation #nx tp_calc += #dz tp_calc
scoreboard players add #nx tp_calc 8000
scoreboard players operation #nz tp_calc = #az tp_calc
scoreboard players operation #nz tp_calc -= #dx tp_calc

# temporary marker holds the exact target position (y copied from the player)
summon marker ~ ~ ~ {Tags:["tp_tmp"]}
execute store result entity @e[type=marker,tag=tp_tmp,limit=1] Pos[0] double 0.001 run scoreboard players get #nx tp_calc
execute store result entity @e[type=marker,tag=tp_tmp,limit=1] Pos[2] double 0.001 run scoreboard players get #nz tp_calc
data modify entity @e[type=marker,tag=tp_tmp,limit=1] Pos[1] set from entity @s Pos[1]

# position from the marker, rotation from the player, so pitch is untouched
execute positioned as @e[type=marker,tag=tp_tmp,limit=1] rotated as @s run tp @s ~ ~ ~ ~-90 ~
kill @e[type=marker,tag=tp_tmp]