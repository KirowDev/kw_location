for k, v in pairs(KIROW.framework) do
    if v then
        Wait(100)
        if k == 'esx' then
            ESX = exports.es_extended:getSharedObject()
        elseif k == 'lena' then
            Lena = exports.lena:getLena()
        end
    end
end