KIROW = {}

KIROW.debug = false
KIROW.key = {'~INPUT_CONTEXT~', 51} -- // Touch E \\ --
KIROW.system = {
    trigger = 'kirowdev:',
    notification = 'lena:Notification'
}
KIROW.framework = {
    esx = true,
    lena = true -- Optionnel
}

KIROW.marker = {
    id = 23,
    scale = vector3(2.0, 2.0, 2.0),
    color = {r = 255, g = 255, b = 255, a = 150},
    affichage = 10.0
}

KIROW.texte3D = {
    active = true,
    texte = 'Je loue une',
    scale = 0.35
}

KIROW.blip = {
    id = 225,
    color = 5,
    scale = 0.8,
    texte = 'Location de véhicule'
}

KIROW.notification = function(texte)
    return Lena:Notification(texte)
end

KIROW.notificationhelp = function(texte)
    Lena:HelpNotification(texte)
end

KIROW.builder = {
    {
        position = {x = 2120.577, y = 4816.136, z = 41.257, heading = 206.905},
        ped = 's_m_y_airworker',
        animation = 'WORLD_HUMAN_AA_SMOKE',
        settings = {
            model = 'revolter',
            spawn = {x = 2122.457, y = 4812.095, z = 41.196, heading = 117.997},
            delete = {x = 2122.521, y = 4812.079, z = 41.196},
            price = 250,
            refund = true -- // Rend la moitier du prix d'origine
        }
    },
}