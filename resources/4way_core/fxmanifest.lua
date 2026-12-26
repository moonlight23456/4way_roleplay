fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_core'
author '4WAY ROLEPLAY'
description '4WAY shared configuration and server utilities'
version '0.1.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server.lua'
}

client_scripts {
    'client.lua'
}

dependencies {
    'es_extended',
    '4way_branding',
    'ox_lib',
    'oxmysql'
}
