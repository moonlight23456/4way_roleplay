fx_version 'cerulean'
game 'gta5'
lua54 'yes'
name '4way_factions'
author '4WAY ROLEPLAY'
description '4WAY faction management, ranks and duty'
version '1.0.0'
shared_scripts { '@ox_lib/init.lua', 'config.lua' }
server_scripts { '@oxmysql/lib/MySQL.lua', 'server.lua' }
client_scripts { 'client.lua' }
dependencies { 'es_extended', 'ox_lib', 'oxmysql', '4way_core', '4way_branding' }
