KIROWDEV = {}
local vehicleData = nil

function KIROWDEV:CreatePeds(model, animation, position)
    local model = GetHashKey(model)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(100)
    end

    local ped = CreatePed(4, model, position.x, position.y, position.z - 0.99, position.heading, 0, 0)
    FreezeEntityPosition(ped, true)
    TaskStartScenarioInPlace(ped, animation, 0, false)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, 1)
end

function KIROWDEV:CreateBlips(id, color, scale, texte, position)
    local blip = AddBlipForCoord(position.x, position.y, position.z)
    SetBlipSprite(blip, id)
    SetBlipColour(blip, color)
    SetBlipScale(blip, scale)
    SetBlipRoute(blip, false)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentString(texte)
    EndTextCommandSetBlipName(blip)
end

function KIROWDEV:CreateMarker(id, position, scale, color)
    DrawMarker(id, position.x, position.y, position.z - 0.99, 0, 0, 0, 0, 0, 0, scale.x, scale.y, scale.z, color.r, color.g, color.b, color.a, false, false, 2, false, nil, nil, false)
end

function KIROWDEV:CreateVehicle(model, position)
    local ped = PlayerPedId()
    local model = GetHashKey(model)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(100)
    end

    local vehicle = CreateVehicle(model, position.x, position.y, position.z, position.heading, true, false)
    TaskWarpPedIntoVehicle(ped, vehicle, -1)
    SetVehicleNumberPlateText(vehicle, 'location')
    SetModelAsNoLongerNeeded(model)
    vehicleData = vehicle
    KIROW.notification('~g~Vous venez de louez un véhicule')
end

function KIROWDEV.DeleteVehicle(boolean)
    if not vehicleData or not DoesEntityExist(vehicleData) then
        KIROW.notification('~r~Aucun véhicule de location à rendre')
        return
    end

    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)

    if veh == vehicleData then
        if boolean then
            TriggerServerEvent(KIROW.system.trigger..'RefundMoney')
        end
        DeleteEntity(vehicleData)
        vehicleData = nil
        KIROW.notification('~g~Vous avez rendu le véhicule de location')
    else
        KIROW.notification('~r~Ce véhicule ne vous appartient pas')
    end
end

function KIROWDEV:CreateText3D(texte, position, scale)
    local onScreen, _x, _y = World3dToScreen2d(position.x, position.y, position.z + 1.0)
    local scale = scale or 0.35

    if onScreen then
        SetTextScale(0.0 * scale, 1.0 * scale)
        SetTextFont(4)
        SetTextProportional(0)
        SetTextColour(255, 255, 255, 255)
        SetTextCentre(true)

        BeginTextCommandDisplayText('STRING')
        AddTextComponentSubstringPlayerName(texte)
        EndTextCommandDisplayText(_x, _y)
    end
end

if KIROW.refundCrash then
    Citizen.CreateThread(function()
        while true do
            Wait(2000)
            if vehicleData and DoesEntityExist(vehicleData) then
                if IsEntityDead(vehicleData) then
                    TriggerServerEvent(KIROW.system.trigger..'RefundMoney')
                    vehicleData = nil
                    KIROW.notification("~r~Votre véhicule de location a été détruit, vous avez été remboursé à moitié")
                end
            end
        end
    end)
end