fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_world'
author '4WAY ROLEPLAY'
description '4WAY hobbies, hidden discoveries and paranormal investigation prototype'
version '0.1.0'

shared_script '@ox_lib/init.lua'
shared_script 'config.lua'
client_script 'client.lua'
server_scripts { '@oxmysql/lib/MySQL.lua', 'server.lua' }

dependencies { 'es_extended', 'ox_lib', 'oxmysql', '4way_branding', '4way_core' }
