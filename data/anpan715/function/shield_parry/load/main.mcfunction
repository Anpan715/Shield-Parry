# -- 導入時処理 --
scoreboard objectives add anpan715.shield_parry.install_massage dummy
execute unless score $anpan715.global.dummyplayer anpan715.shield_parry.install_massage matches 1 \
    run function anpan715:shield_parry/load/init