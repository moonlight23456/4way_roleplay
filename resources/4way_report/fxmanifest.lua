fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_report'
author '4WAY ROLEPLAY'
description 'Player reports with cooldown, staff claim and SQL history'
version '0.1.0'

shared_script '@ox_lib/init.lua'
server_scripts { '@oxmysql/lib/MySQL.lua', 'server.lua' }
client_script 'client.lua'

dependencies { 'es_extended', 'ox_lib', 'oxmysql', '4way_branding', '4way_core' }
