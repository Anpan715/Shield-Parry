# -- スコア初期化 --
execute unless score @s anpan715.shield_parry.parry_cooldown matches -2147483648..2147483647 \
    run scoreboard players set @s anpan715.shield_parry.parry_cooldown 0

# -- パリィ --
# パリィ猶予タイマーがパリィ猶予時間を超えた場合、パリィ猶予タイマーを0にする
execute if score @s anpan715.shield_parry.parry_time = $anpan715.global.dummyplayer anpan715.shield_parry.parry_window \
    run scoreboard players set @s anpan715.shield_parry.parry_time 0

# パリィ猶予タイマーが1以下の場合、パリィ処理を終了する
execute if score @s anpan715.shield_parry.parry_time matches ..0 \
    run function anpan715:shield_parry/parry/end

# 盾にダメージ無効化用の隠しエンチャントを付ける
execute if items entity @s weapon.mainhand minecraft:shield \
    unless items entity @s weapon.mainhand minecraft:shield[minecraft:enchantments~[{enchantments:"anpan715:shield_parry_guard"}]] \
        run item modify entity @s weapon.mainhand anpan715:shield_parry/add_guard
execute if items entity @s weapon.offhand minecraft:shield \
    unless items entity @s weapon.offhand minecraft:shield[minecraft:enchantments~[{enchantments:"anpan715:shield_parry_guard"}]] \
        run item modify entity @s weapon.offhand anpan715:shield_parry/add_guard

# クールタイムインジケータ
function anpan715:shield_parry/indicator/main