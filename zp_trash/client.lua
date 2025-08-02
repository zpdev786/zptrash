local cooldown = false

lib.callback.register('zejaytash:canSearch', function()
    return not cooldown
end)

for _, model in pairs(Config.Poubelles) do
    exports.ox_target:addModel(model, {
        label = 'Fouiller la poubelle',
        icon = 'fa-solid fa-dumpster',
        onSelect = function()
            if cooldown then
                lib.notify({ type = 'error', description = 'Tu dois attendre !' })
                return
            end

            local success = lib.skillCheck({'easy', 'easy', {areaSize = 45, speedMultiplier = 0.5}, 'medium'}, {'a'})
            if success then
                TriggerServerEvent('zejaytash:reward')
                if Config.UseUI then
                    SendNUIMessage({ action = 'show' })
                end
            else
                lib.notify({ type = 'error', description = 'Échec de la fouille...' })
            end

            cooldown = true
            SetTimeout(Config.Cooldown * 1000, function()
                cooldown = false
            end)
        end
    })
end