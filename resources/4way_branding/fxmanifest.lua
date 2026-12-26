fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name '4way_branding'
author '4WAY ROLEPLAY'
description 'Official black and gold branding, loading screen, HUD and notifications'
version '0.2.0'

ui_page 'web/hud.html'
loadscreen 'web/loading.html'

files {
    'web/hud.html',
    'web/loading.html',
    'web/style.css',
    'web/hud.js',
    'web/loading.js',
    'web/logo.svg',
    'web/frc_coin.png'
}

client_script 'client.lua'
server_script 'server.lua'

dependencies { 'es_extended' }
