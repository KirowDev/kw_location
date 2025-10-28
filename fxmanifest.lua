fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'KirowDev' -- // Please ne changer pas \\ --
description 'Script de location'

shared_scripts {
    '@es_extended/imports.lua',
    'shared/shared.lua',
}

client_scripts {
    'framework.lua',
    'client/functions.lua',
    'client/main.lua'
}

server_scripts {
    'framework.lua',
    'server/main.lua'
}