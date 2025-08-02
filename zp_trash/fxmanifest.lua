fx_version 'cerulean'
game 'gta5'

description 'script de loot dans les poubelles configurable créer par ZeJay de chez Zp developpement'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'utils.lua'
}

client_script 'client.lua'
server_script 'server.lua'

files {
    'html/ui.html',
    'html/style.css',
    'html/app.js'
}

ui_page 'html/ui.html'
