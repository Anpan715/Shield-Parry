# 演出
playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 0.8 1.5

# パリィ開始処理
scoreboard players set @s anpan715.shield_parry.parry_time 1
scoreboard players operation @s anpan715.shield_parry.parry_cooldown = $anpan715.global.dummyplayer anpan715.shield_parry.parry_fail_cooldown
tag @s add anpan715.shield_parry.parry
tag @s remove anpan715.shield_parry.success
scoreboard players set @s anpan715.shield_parry.temp 17

# ノックバック軽減付与
attribute @s minecraft:knockback_resistance base set 1