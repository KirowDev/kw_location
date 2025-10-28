local KIROWDEV =  {}
local rentals = {}

function KIROWDEV:debug(msg)
    if KIROW.debug then
        print(msg)
    end
end

RegisterServerEvent(KIROW.system.trigger..'CheckMoney')
AddEventHandler(KIROW.system.trigger..'CheckMoney', function(model, spawn)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then KIROWDEV:debug('[SERVER] → Impossible de trouver l\'id du joueur') return end

    local selected
    for _, data in pairs(KIROW.builder) do
        if data.settings.model == model then
            selected = data
            break
        end
    end

    if not selected then
        KIROWDEV:debug(('[SECURITY] %s a essayé de louer un modèle inconnu (%s)'):format(GetPlayerName(src), model))
        return
    end

    local price = tonumber(selected.settings.price) or 0
    if price <= 0 then return end

    if xPlayer.getMoney() < price then
        TriggerClientEvent(KIROW.system.notification, src, '~r~Vous n\'avez pas assez d\'argent sur vous')
        return
    end

    xPlayer.removeMoney(price)

    rentals[src] = {
        model = model,
        price = price,
        refundable = selected.settings.refund,
        refunded = false
    }

    TriggerClientEvent(KIROW.system.trigger..'CreateVehicleLocation', src, model, spawn)
    KIROWDEV:debug(('[SERVER] %s a loué %s pour %s%s'):format(GetPlayerName(src), model, price, KIROW.sign))
end)

RegisterServerEvent(KIROW.system.trigger..'RefundMoney')
AddEventHandler(KIROW.system.trigger..'RefundMoney', function(refund)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then KIROWDEV:debug('[SERVER] → Impossible de trouver l\'id du joueur') return end

    local rental = rentals[src]
    if not rental then return end
    if not rental.refundable then return end
    if rental.refunded then return end

    local Amount = math.floor(rental.price / 2)
    xPlayer.addMoney(Amount)

    rentals[src].refunded = true
    TriggerClientEvent(KIROW.system.notification, src, '~g~Vous avez été remboursé de '..Amount..''..KIROW.sign)
    KIROWDEV:debug(('[SERVER] %s remboursé de %s%s'):format(GetPlayerName(src), Amount, KIROW.sign))
end)

AddEventHandler('playerDropped', function()
    local src = source
    if KIROW.refundCrash then
        local rental = rentals[src]
        if rental and not rental.refunded then
            local Amount = math.floor(rental.price / 2)
            local xPlayer = ESX.GetPlayerFromId(src)
            if xPlayer then
                xPlayer.addMoney(Amount)
                KIROWDEV:debug(('[SERVER] %s déconnecté → refund automatique de %s%s'):format(GetPlayerName(src), Amount, KIROW.sign))
            end
        end
    end
    rentals[src] = nil
end)