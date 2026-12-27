# -- クールタイムインジケータ --
# パリィ猶予中は残り猶予時間を表示する
execute if score @s anpan715.shield_parry.parry_time matches 1.. \
    run return run function anpan715:shield_parry/indicator/parry

# クールダウン中は回復具合を表示する
execute if score @s anpan715.shield_parry.parry_cooldown matches 1.. \
    run return run function anpan715:shield_parry/indicator/cooldown

# クールダウン終了時は満タンを一度表示して、表示状態を終了する
execute if score @s anpan715.shield_parry.temp matches 0..17 \
    run return run function anpan715:shield_parry/indicator/finish

# 表示状態でないのに成功タグだけ残っていた場合は掃除する
tag @s remove anpan715.shield_parry.success
