fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_admin'
author '4WAY ROLEPLAY'
description 'Duty-gated admin panel and server-validated tools'
version '0.1.0'

shared_script '@ox_lib/init.lua'
client_script 'client.lua'
server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

dependencies { 'es_extended', 'ox_lib', 'oxmysql', '4way_branding', '4way_core' }
