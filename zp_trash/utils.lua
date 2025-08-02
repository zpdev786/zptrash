function SendWebhookLog(title, message, color)
    local embed = {
        {
            ['title'] = title,
            ['description'] = message,
            ['color'] = color,
            ['footer'] = { ['text'] = os.date('%d/%m/%Y - %H:%M:%S') }
        }
    }
    PerformHttpRequest(Config.DiscordWebhook, function() end, 'POST', json.encode({
        username = Config.WebhookName,
        embeds = embed,
        avatar_url = Config.WebhookIcon
    }), { ['Content-Type'] = 'application/json' })
end