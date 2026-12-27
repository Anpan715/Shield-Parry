# バーの本数を0～17に収める
execute if score @s anpan715.shield_parry.temp matches ..-1 \
    run scoreboard players set @s anpan715.shield_parry.temp 0
execute if score @s anpan715.shield_parry.temp matches 18.. \
    run scoreboard players set @s anpan715.shield_parry.temp 17

# 本数に対応する文字列を取得してactionbarに表示する
execute store result storage anpan715:shield_parry args.filled int 1 \
    run scoreboard players get @s anpan715.shield_parry.temp

function anpan715:shield_parry/indicator/get_bar with storage anpan715:shield_parry args
function anpan715:shield_parry/indicator/display with storage anpan715:shield_parry args

data remove storage anpan715:shield_parry args
