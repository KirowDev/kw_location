KIROW = {}

KIROW.debug = true
KIROW.key = {'~INPUT_CONTEXT~', 51} -- // Touch E \\ --
KIROW.sign = '$'
KIROW.refundCrash = true -- // Permet de rembourser le joueur lors d'un crash ou explosion \\ --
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
    scale = vector3(10.0, 10.0, 10.0),
    color = {r = 255, g = 255, b = 255, a = 150},
    affichage = 15.0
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
        position = {x = 3373.586, y = 5183.497, z = 1.460, heading = 83.730},
        ped = 's_m_y_airworker',
        animation = 'WORLD_HUMAN_AA_SMOKE',
        settings = {
            model = 'tug',
            spawn = {x = 3391.827, y = 5207.058, z = 2.890, heading = 266.898},
            delete = {x = 3391.827, y = 5207.058, z = 2.890},
            price = 250,
            refund = true -- // Rend la moitier du prix d'origine
        }
    },
    {
        position = {x = 3323.569, y = 5154.341, z = 18.285, heading = 215.537},
        ped = 's_m_y_airworker',
        animation = 'WORLD_HUMAN_AA_SMOKE',
        settings = {
            model = 'adder',
            spawn = {x = 3326.333, y = 5150.575, z = 18.307, heading = 121.205},
            delete = {x = 3326.352, y = 5150.575, z = 18.307},
            price = 250,
            refund = true -- // Rend la moitier du prix d'origine
        }
    },
}