# 演出
playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 0.8 1.5

# パリィ開始処理
scoreboard players set @s anpan715.shield_parry.parry_time 1
scoreboard players operation @s anpan715.shield_parry.parry_cooldown = $anpan715.global.dummyplayer anpan715.shield_parry.parry_fail_cooldown
tag @s add anpan715.shield_parry.parry
tag @s remove anpan715.shield_parry.success
scoreboard players set @s anpan715.shield_parry.temp 17

# 耐性付与
$summon area_effect_cloud ~ ~ ~ {\
    Tags:[\
        "anpan715.shield_parry.resis_aec"\
    ],\
    custom_particle:{\
        type:"block",\
        block_state:"minecraft:air"\
    },\
    Radius:0.1f,\
    Duration:7,\
    DurationOnUse:-7,\
    Age:4,\
    WaitTime:0,\
    potion_contents:{\
        custom_effects:[\
            {\
                id:"minecraft:resistance",\
                amplifier:4,\
                duration:$(parry_window),\
                show_particles:false\
            }\
        ]\
    }\
}

$execute at @s as @n[tag=anpan715.shield_parry.resis_aec,type=area_effect_cloud] \
    run scoreboard players set @s anpan715.global.player_id $(player_id)

# ノックバック軽減付与
attribute @s minecraft:knockback_resistance base set 1