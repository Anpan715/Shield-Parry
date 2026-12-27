# -- パリィ終了処理 --
# 成功しなかった場合は失敗演出を出す
execute if entity @s[tag=anpan715.shield_parry.parry,tag=!anpan715.shield_parry.success] \
    run particle minecraft:dust{color:[0.0,0.0,0.0],scale:1.0} ~ ~1 ~ 0.3 0.5 0.3 0 12 normal @a
execute if entity @s[tag=anpan715.shield_parry.parry,tag=!anpan715.shield_parry.success] \
    run playsound minecraft:item.shield.break player @a ~ ~ ~ 0.5 1.4

attribute @s[tag=anpan715.shield_parry.parry] minecraft:knockback_resistance base reset

advancement revoke @s only anpan715:shield_parry/parry_trigger
tag @s remove anpan715.shield_parry.parry
