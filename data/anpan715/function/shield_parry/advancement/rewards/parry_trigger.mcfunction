# パリィ処理を開始
scoreboard players set @s anpan715.shield_parry.parry_time 1
scoreboard players operation @s anpan715.shield_parry.parry_cooldown = $anpan715.global.dummyplayer anpan715.shield_parry.parry_fail_cooldown

# -- 演出 --
playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 0.8 1.5