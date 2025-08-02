ESX = exports.es_extended:getSharedObject()

local cooldowns = {}

RegisterNetEvent('zejaytash:reward', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    if cooldowns[src] and os.time() < cooldowns[src] then
        DropPlayer(src, 'Trigger Spam')
        return
    end

    local loot = Config.LootItems[math.random(#Config.LootItems)]
    local amount = math.random(loot.min, loot.max)
    exports.ox_inventory:AddItem(src, loot.item, amount)

    cooldowns[src] = os.time() + Config.Cooldown

    SendWebhookLog('🗑️ ZP Trash', ('%s a fouillé une poubelle et a trouvé x%s %s'):format(xPlayer.getName(), amount, loot.item), 314565)
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    cooldowns[src] = nil
end)
