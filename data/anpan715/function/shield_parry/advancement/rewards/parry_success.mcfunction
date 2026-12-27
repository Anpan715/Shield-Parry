execute if entity @s[tag=anpan715.shield_parry.success] run return 0

# 演出
particle minecraft:firework ~ ~1 ~ 0.2 0.5 0.2 0.1 10 normal @a
playsound block.anvil.place player @a ~ ~ ~ 0.8 1.5

# 成功処理
scoreboard players operation @s anpan715.shield_parry.parry_cooldown = $anpan715.global.dummyplayer anpan715.shield_parry.parry_success_cooldown
tag @s add anpan715.shield_parry.success
advancement revoke @s only anpan715:shield_parry/parry_success
effect give @s strength 2 0 false