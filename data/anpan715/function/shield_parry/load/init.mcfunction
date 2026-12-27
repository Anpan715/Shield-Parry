# 初回フラグを折る
scoreboard players set $anpan715.global.dummyplayer anpan715.shield_parry.install_message 1

# インストールメッセージ
tellraw @a [\
    {\
        text:"Shield Parry",\
        color:"yellow"\
    },\
    { \
        text:"がインストールされました。\n必要に応じて",\
        color:"green"\
    },\
    { \
        text:"ここをクリック",\
        color:"blue",\
        underlined:true,\
        hover_event:{\
            "action":"show_text",\
            "value":{"text":"*要OP権限"}\
        },\
        click_event:{\
            "action":"show_dialog",\
            "dialog": "anpan715:shield_parry/admin_panel" \
        }\
    },\
    { \
        text:"して設定を行ってください。\nまた、ゲームメニューからも設定にアクセスできます。",\
        color:"green"\
    },\
    { \
        text:"\n                                                 by ",\
        color:"light_purple"\
    },\
    { \
        text:"Anpan715",\
        color:"light_purple",\
        underlined:true,\
        hover_event:{\
            "action":"show_text",\
            "value":{"text":"GitHubページを開く"}\
        },\
        click_event:{\
            "action":"open_url",\
            "url":"https://github.com/Anpan715"\
        }\
    } \
]

# -- スコアボード作成 --
scoreboard objectives add anpan715.shield_parry.temp dummy

scoreboard objectives add anpan715.shield_parry.parry_time dummy

scoreboard objectives add anpan715.shield_parry.parry_window dummy

scoreboard players set $anpan715.global.dummyplayer anpan715.shield_parry.parry_window 5

scoreboard objectives add anpan715.shield_parry.parry_success_cooldown dummy
scoreboard objectives add anpan715.shield_parry.parry_fail_cooldown dummy
scoreboard objectives add anpan715.shield_parry.parry_cooldown dummy

scoreboard players set $anpan715.global.dummyplayer anpan715.shield_parry.parry_success_cooldown 5
scoreboard players set $anpan715.global.dummyplayer anpan715.shield_parry.parry_fail_cooldown 20