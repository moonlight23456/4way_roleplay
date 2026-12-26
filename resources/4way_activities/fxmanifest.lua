fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_activities'
author '4WAY ROLEPLAY'
description 'Civil jobs and hobbies with server-validated checkpoints'
version '0.1.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts { 'client.lua' }
server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

dependencies { 'es_extended', 'ox_lib', 'oxmysql', '4way_branding', '4way_core' }
