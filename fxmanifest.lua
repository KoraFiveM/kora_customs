fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'kora_customs'
author 'Kora'
version '1.0.0'
description 'Public self-service cosmetic vehicle customisation'

-- Satisfies resources which only declare the retired qb-customs dependency.
-- kora_customs deliberately does not reproduce qb-customs' unsafe purchase
-- events; its own checkout callback revalidates every client claim.
provide 'qb-customs'

dependencies {
    'kora_lib',
    'kora_core',
    'kora_target'
}

shared_script '@kora_lib/init.lua'
files { 'locales/*.lua' }
shared_scripts {
    'shared/config.lua',
    'shared/catalog.lua',
    'shared/camera.lua',
    'shared/horn.lua'
}

client_script 'client/main.lua'
server_scripts {
    '@kora_sql/init.lua',
    'server/main.lua',
    -- Optional FFT hooks: returns immediately unless fft_kora_hooks is true.
    'server/fft_hooks_server.lua'
}

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

server_script 'server/kora_versioncheck.lua'
