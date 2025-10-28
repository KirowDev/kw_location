local KIROWDEV = {}

if KIROW.debug then
    function KIROWDEV:debug(texte)
        print(texte)
    end
end

RegisterServerEvent(KIROW.system.trigger..'CheckMoney')
AddEventHandler(KIROW.system.trigger..'CheckMoney', function(model, type, spawn)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then KIROWDEV:debug('[SERVER] → Impossible de trouver l\'id du joueur') return end

    if xPlayer.getMoney() >= type then
        xPlayer.removeInventoryItem('money', type)
        TriggerClientEvent(KIROW.system.trigger..'CreateVehicleLocation', src, model, spawn)
        KIROWDEV.debug('[SERVER] → Retrait de l\'argent en liquide et création du véhicule')
    else
        TriggerClientEvent(KIROW.system.notification, src, '~r~Vous n\'avez pas assez d\'argent sur vous')
        KIROWDEV.debug('[SERVER] → Argent non trouver notification de refus activer')
    end
end)

RegisterServerEvent(KIROW.system.trigger..'RefundMoney')
AddEventHandler(KIROW.system.trigger..'RefundMoney', function(refund)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then KIROWDEV:debug('[SERVER] → Impossible de trouver l\'id du joueur') return end

    local Amount = tonumber(refund)
    if not Amount or Amount <= 0 then
        KIROWDEV:debug('[SERVER] → Montant invalide reçu : %s'):format(refund)
        return
    end

    local Half = math.floor(Amount / 2)
    xPlayer.addMoney(Half)
    TriggerClientEvent(KIROW.system.notification, src, '~g~Vous avez été remboursé de '..Half..'$')
end)