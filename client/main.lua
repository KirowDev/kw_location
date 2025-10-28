--[[

██████╗  █████╗ ████████╗ █████╗ 
██╔══██╗██╔══██╗╚══██╔══╝██╔══██╗
██║  ██║███████║   ██║   ███████║
██║  ██║██╔══██║   ██║   ██╔══██║
██████╔╝██║  ██║   ██║   ██║  ██║
╚═════╝ ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝
                                 
]]

Citizen.CreateThread(function()
    for _, data in pairs(KIROW.builder) do
        KIROWDEV:CreateBlips(KIROW.blip.id, KIROW.blip.color, KIROW.blip.scale, KIROW.blip.texte, data.position)
        KIROWDEV:CreatePeds(data.ped, data.animation, data.position)
    end
end)

--[[

███████╗ ██████╗██████╗ ██╗██████╗ ████████╗
██╔════╝██╔════╝██╔══██╗██║██╔══██╗╚══██╔══╝
███████╗██║     ██████╔╝██║██████╔╝   ██║   
╚════██║██║     ██╔══██╗██║██╔═══╝    ██║   
███████║╚██████╗██║  ██║██║██║        ██║   
╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝╚═╝        ╚═╝   
                                            
]]

Citizen.CreateThread(function()
    while true do
        local sleep = 750

        local ped = PlayerPedId()
        local pCoords = GetEntityCoords(ped)
        local veh = GetVehiclePedIsIn(ped, false)
        for _, data in pairs(KIROW.builder) do
            local dst = #(pCoords- vector3(data.position.x, data.position.y, data.position.z))
            if dst < KIROW.marker.affichage and KIROW.texte3D.active then
                sleep = 0
                KIROWDEV:CreateText3D(KIROW.texte3D.texte..' '..data.settings.model, data.position, KIROW.texte3D.scale)
            end
            if dst < 2.0 then
                KIROW.notificationhelp(('Appuyez sur %s pour louer le véhicule (%s$)'):format(KIROW.key[1], data.settings.price))
                if IsControlJustPressed(0, KIROW.key[2]) then
                    TriggerServerEvent(KIROW.system.trigger..'CheckMoney', data.settings.model , data.settings.price, data.settings.spawn)
                end
            end

            local dst1 = #(pCoords - vector3(data.settings.delete.x, data.settings.delete.y, data.settings.delete.z))
            if dst1 < KIROW.marker.affichage and veh ~= 0 then
                sleep = 0
                KIROWDEV:CreateMarker(KIROW.marker.id, data.settings.delete, KIROW.marker.scale, KIROW.marker.color)
            end
            if dst1 < 2.0 and veh ~= 0 then
                KIROW.notificationhelp(('Appuyez sur %s pour rendre la location'):format(KIROW.key[1]))
                if IsControlJustPressed(0, KIROW.key[2]) then
                    if data.settings.refund then
                        TriggerServerEvent(KIROW.system.trigger..'RefundMoney', data.settings.price)
                    end
                    KIROWDEV:DeleteVehicle()
                end
            end
        end

        Citizen.Wait(sleep)
    end
end)

RegisterNetEvent(KIROW.system.trigger..'CreateVehicleLocation', function(model, spawn)
    KIROWDEV:CreateVehicle(model, spawn)
end)