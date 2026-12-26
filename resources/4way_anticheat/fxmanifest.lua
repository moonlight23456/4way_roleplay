fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_anticheat'
author '4WAY ROLEPLAY'
description 'Conservative server-side anomaly logging; no automatic bans'
version '0.1.0'

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

dependencies { 'es_extended', 'oxmysql', '4way_branding', '4way_core' }
