--
hg = hg or {}

local bandanamat = Material("mats_jack_gmod_sprites/respirator_vignette.png")

hg.Accessories = {
	["none"] = {},

    ["bp_assault_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_assault_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.82, -5.34, 0), Angle(0, 78.8, 90), 0.99},
        fempos = {Vector(-7.86, -5.76, 0.01), Angle(0, 82.3, 90), 0.894},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Assault Backpack",
    },

    ["bp_burlap_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_burlap_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-9,-3,0), Angle(0,80,90), 1},
        fempos = {Vector(-10.5,-5,0), Angle(0,80,90), 0.95},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Burlap Backpack",
    },

    ["bp_burlap_courier_bag"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_burlap_courier_bag.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-9,-3,0), Angle(0,80,90), 1},
        fempos = {Vector(-9.77, -3.46, 0.08), Angle(0, 82.1, 90), 0.89},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Burlap Courier Bag",
    },

    ["bp_canvas_bag"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_canvas_bag.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-11.38, 5.26, -0.52), Angle(0, 80.2, 90), 0.957},
        fempos = {Vector(-13.6, 4.39, 0), Angle(0, 82.7, 90), 0.951},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Canvas Bag",
    },

    ["bp_combat_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_combat_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-10.05, -6.08, 0), Angle(0, 81.5, 90), 0.959},
        fempos = {Vector(-10.55, -6.54, 0), Angle(0, 82.1, 90), 0.892},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Combat Backpack",
    },

    ["bp_drybag_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_drybag_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-8.4, -6.26, 0), Angle(0, 80.9, 90), 0.982},
        fempos = {Vector(-8.92, -6.69, -0.01), Angle(0, 84.5, 90), 0.926},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Drybag Backpack",
    },

    ["bp_duffel_bag"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_duffel_bag.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-20,-0,-4), Angle(0,75,90), 1},
        fempos = {Vector(-21.98, -2.62, -4), Angle(0, 83, 90), 1.003},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Duffel Bag",
    },

    ["bp_field_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_field_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-8,-5.5,0), Angle(0,80,90), 1},
        fempos = {Vector(-9.84, -7.65, 0), Angle(0, 76, 90), 1.007},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Field Backpack",
    },

    ["bp_hannahs_hunter_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_hannahs_hunter_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-10.5,-5,0), Angle(0,80,90), 1},
        fempos = {Vector(-9.84, -6.2, 0), Angle(0, 84.8, 90), 0.883},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Hannah's Hunter Backpack",
    },

    ["bp_hiking_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_hiking_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-9,-5,0), Angle(0,80,90), 1},
        fempos = {Vector(-8.65, -5.47, 0), Angle(0, 82.1, 90), 0.88},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Hiking Backpack",
    },

    ["bp_mountain_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_mountain_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.64, -6.75, 0), Angle(0, 78.3, 90), 0.965},
        fempos = {Vector(-8.35, -7.33, 0), Angle(0, 79.4, 90), 0.902},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Mountain Backpack",
    },

    ["bp_school_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_school_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-4,-5,0), Angle(0,80,95), 1},
        fempos = {Vector(-3.94, -4.43, -0.03), Angle(0, 82.5, 90), 0.819},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "School Backpack",
    },

    ["bp_sling_bag"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_sling_bag.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-13.67, -2.56, 0.05), Angle(0, 79.2, 90), 0.951},
        fempos = {Vector(-14.38, -3.73, -0.03), Angle(0, 84.4, 90), 0.933},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Sling Bag",
    },

    ["bp_tactical_backpack"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_tactical_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-8.27, -5.39, 0), Angle(0, 78.8, 90), 0.99},
        fempos = {Vector(-8.12, -5.84, 0), Angle(0, 81.1, 90), 0.872},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Tactical Backpack",
    },

    ["fe_mime_mask"] = {
        model = "models/gruchk/jmod_dayz/face/fe_mime_mask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.07, -1.72, 0), Angle(0, -77.2, -90), 0.923},
        fempos = {Vector(2.25, -1.44, 0), Angle(0, -82.5, -90), 0.918},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Mime Mask",
    },

    ["facecover_arafat"] = {
        model = "models/eft/facecover/facecover_arafat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.29, -0.24, 0), Angle(0, -74.2, -90), 1.137},
        fempos = {Vector(0.87, -0.36, 0), Angle(0, -71.1, -90), 1.163},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Arafat",
    },

    ["facecover_beard_red"] = {
        model = "models/eft/facecover/facecover_beard_red.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.93, -1.07, 0), Angle(0, -74.8, -90), 0.885},
        fempos = {Vector(0.95, -1.02, 0), Angle(0, -75.1, -90), 0.871},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Red Beard",
    },

    ["facecover_beard_santa"] = {
        model = "models/eft/facecover/facecover_beard_santa.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.83, -1.66, 0), Angle(0, -74.8, -90), 0.885},
        fempos = {Vector(1.15, -1.21, 0), Angle(0, -80.1, -90), 0.871},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Santa Beard",
    },

    ["facecover_boss_black_knight"] = {
        model = "models/eft/facecover/facecover_boss_black_knight.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.16, -0.64, 0), Angle(0, -74, -90), 1.005},
        fempos = {Vector(1.23, -0.27, 0), Angle(0, -77.4, -90), 1.104},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Black Knight Boss Mask",
    },

    ["facecover_coldgear"] = {
        model = "models/eft/facecover/facecover_coldgear.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.36, -0.75, 0), Angle(0, -76.8, -90), 1.006},
        fempos = {Vector(1.55, -0.06, 0), Angle(0, -81.5, -90), 1.147},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Coldgear Balaclava",
    },

    ["facecover_glorious"] = {
        model = "models/eft/facecover/facecover_glorious.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.49, -0.66, 0), Angle(0, -83.1, -90), 0.928},
        fempos = {Vector(1.44, -0.57, 0), Angle(0, -81.4, -90), 0.904},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Glorious Mask",
    },

    ["facecover_halloween_jason"] = {
        model = "models/eft/facecover/facecover_halloween_jason.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.3, -1.24, 0), Angle(0, -71.4, -90), 0.936},
        fempos = {Vector(1.1, -1.16, 0), Angle(0, -68.7, -90), 0.953},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Jason Mask",
    },

    ["facecover_halloween_kaonasi"] = {
        model = "models/eft/facecover/facecover_halloween_kaonasi.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.6, -1.18, 0), Angle(0, -69.8, -90), 0.996},
        fempos = {Vector(1.81, -0.8, 0), Angle(0, -75.3, -90), 1.117},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Kaonasi Mask",
    },

    ["facecover_halloween_micheal"] = {
        model = "models/eft/facecover/facecover_halloween_micheal.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.14, -0.89, 0), Angle(0, -72.2, -90), 1.017},
        fempos = {Vector(1.19, -0.35, 0), Angle(0, -75.3, -90), 1.14},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Michael Myers Mask",
    },

    ["facecover_halloween_skull"] = {
        model = "models/eft/facecover/facecover_halloween_skull.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2, -0.81, 0), Angle(0, -67.7, -90), 0.981},
        fempos = {Vector(0.98, -0.48, 0), Angle(0, -79.8, -90), 1.025},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Halloween Skull",
    },

    ["facecover_halloween_slander"] = {
        model = "models/eft/facecover/facecover_halloween_slander.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.14, -1.14, 0), Angle(0, -67.3, -90), 0.99},
        fempos = {Vector(1.15, -0.68, 0), Angle(0, -76.4, -90), 1.057},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Slander Mask",
    },

    ["facecover_halloween_vampire"] = {
        model = "models/eft/facecover/facecover_halloween_vampire.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.46, -0.77, 0), Angle(0, -75.6, -90), 0.999},
        fempos = {Vector(1.39, -0.42, 0), Angle(0, -76.1, -90), 1.085},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Vampire Mask",
    },

    ["facecover_hockey_01"] = {
        model = "models/eft/facecover/facecover_hockey_01.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.28, -0.88, 0), Angle(0, -71.2, -90), 0.939},
        fempos = {Vector(1.38, -0.58, 0), Angle(0, -73.4, -90), 0.969},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Hockey Mask 1",
    },

    ["facecover_hockey_02"] = {
        model = "models/eft/facecover/facecover_hockey_02.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.23, -0.9, 0), Angle(0, -70.1, -90), 0.94},
        fempos = {Vector(1.53, -0.42, 0), Angle(0, -76.1, -90), 0.995},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Hockey Mask 2",
    },

    ["facecover_mask"] = {
        model = "models/eft/facecover/facecover_mask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.08, -0.67, 0), Angle(0, -76.3, -90), 1.022},
        fempos = {Vector(1.16, -0.86, 0), Angle(0, -75.9, -90), 0.934},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Face Mask",
    },

    ["facecover_mask_skull"] = {
        model = "models/eft/facecover/facecover_mask_skull.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.25, -1.23, 0), Angle(0, -70.9, -90), 1.01},
        fempos = {Vector(1.76, -0.69, 0), Angle(0, -78.8, -90), 1.102},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Skull Mask",
    },

    ["facecover_mustache"] = {
        model = "models/eft/facecover/facecover_mustache.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.07, -1.11, 0), Angle(0, -74.1, -90), 0.884},
        fempos = {Vector(1.15, -1.02, 0), Angle(0, -75.1, -90), 0.871},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Fake Mustache",
    },

    ["facecover_nomex"] = {
        model = "models/eft/facecover/facecover_nomex.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.2, -0.9, 0), Angle(0, -72.6, -90), 1.024},
        fempos = {Vector(1.3, -0.42, 0), Angle(0, -76.2, -90), 1.136},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Nomex Balaclava",
    },

    ["facecover_pestily"] = {
        model = "models/eft/facecover/facecover_pestily.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.21, -1.28, 0), Angle(0, -77.5, -90), 0.979},
        fempos = {Vector(1.44, -0.92, 0), Angle(0, -79.7, -90), 0.923},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Pestily Mask",
    },

    ["facecover_pipe"] = {
        model = "models/eft/facecover/facecover_pipe.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.83, -1.07, 0), Angle(0, -74.8, -90), 0.885},
        fempos = {Vector(0.95, -1.79, 0), Angle(0, -80.1, -90), 0.871},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Smoking Pipe",
    },

    ["facecover_redflame"] = {
        model = "models/eft/facecover/facecover_redflame.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.1, -1.03, 0), Angle(0, -74.8, -90), 0.974},
        fempos = {Vector(1.57, -0.53, 0), Angle(0, -82.5, -90), 0.974},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Red Flame Mask",
    },

    ["facecover_respirator_3m"] = {
        model = "models/eft/facecover/facecover_respirator_3m.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.8, -0.86, 0), Angle(0, -85.9, -90), 0.934},
        fempos = {Vector(2.13, -0.85, 0), Angle(0, -91, -90), 0.906},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "3M Respirator",
    },

    ["facecover_scavbalaclava"] = {
        model = "models/eft/facecover/facecover_scavbalaclava.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.09, -1.28, 0), Angle(0, -76.1, -90), 0.977},
        fempos = {Vector(1.31, -0.76, 0), Angle(0, -80, -90), 1.029},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Scav Balaclava",
    },

    ["facecover_scavbalaclava_black"] = {
        model = "models/eft/facecover/facecover_scavbalaclava_black.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.32, -1.06, 0), Angle(0, -76.1, -90), 0.962},
        fempos = {Vector(0.99, -0.94, 0), Angle(0, -73.5, -90), 1.06},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Black Scav Balaclava",
    },

    ["facecover_shatteredmask"] = {
        model = "models/eft/facecover/facecover_shatteredmask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.34, -1.05, 0), Angle(0, -73.8, -90), 0.92},
        fempos = {Vector(1.39, -0.91, 0), Angle(0, -75.2, -90), 0.913},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Shattered Mask",
    },

    ["facecover_shemagh"] = {
        model = "models/eft/facecover/facecover_shemagh.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.41, -0.91, 0), Angle(0, -77.6, -90), 0.971},
        fempos = {Vector(1.17, -0.7, 0), Angle(0, -75.9, -90), 1.052},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Shemagh",
    },

    ["facecover_skullmask"] = {
        model = "models/eft/facecover/facecover_skullmask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.36, -0.95, 0), Angle(0, -73.8, -90), 0.9},
        fempos = {Vector(1.33, -0.6, 0), Angle(0, -80.4, -90), 0.888},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "mask",
        name = "Skull Balaclava",
    },

    ["facecover_smoke"] = {
        model = "models/eft/facecover/facecover_smoke.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.19, -1.19, 0), Angle(0, -76.6, -90), 1},
        fempos = {Vector(1.16, -0.6, 0), Angle(0, -79.2, -90), 1.107},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "face",
        fit = "cover",
        name = "Smoke Balaclava",
    },

    ["hs_ghillie_hood"] = {
        model = "models/gruchk/jmod_dayz/hats/hs_ghillie_hood.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-0.25, -1.91, 0), Angle(0, -74, -90), 1.118},
        fempos = {Vector(-2.22, -2.31, 0), Angle(0, -74.6, -90), 1.126},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        fit = "cover",
        name = "Ghillie Hood",
    },

    ["hw_baseball_cap"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_baseball_cap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.95, 0.1, 0), Angle(0, -74.2, -90), 0.958},
        fempos = {Vector(3.94, 0.02, 0), Angle(0, -73.2, -90), 0.978},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Black Baseball Cap",
    },

    ["hw_beanie"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_beanie.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.3, 0.16, 0), Angle(0, -84, -90), 0.961},
        fempos = {Vector(3.28, 0.07, 0), Angle(0, -83, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Black Beanie",
    },

    ["hw_flat_cap"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_flat_cap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.3, -0.07, 0), Angle(0, -72.5, -90), 0.985},
        fempos = {Vector(4.3, -0.15, 0), Angle(0, -71.5, -90), 1.005},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Flat Cap",
    },

    ["hw_headdress"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_headdress.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.01, -0.49, 0), Angle(0, -66, -90), 0.938},
        fempos = {Vector(-0.07, -0.65, 0), Angle(0, -65, -90), 0.957},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Wolf Headdress",
    },

    ["hw_radar_cap"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_radar_cap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.96, -0.07, 0), Angle(0, -80.5, -90), 1.039},
        fempos = {Vector(2.94, -0.17, 0), Angle(0, -79.5, -90), 1.06},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Visor Beanie",
    },

    ["hw_sherpa_hat"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_sherpa_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.82, -0.26, 0), Angle(0, -79.6, -90), 1.046},
        fempos = {Vector(1.78, -0.39, 0), Angle(0, -78.6, -90), 1.068},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Sherpa Hat",
    },

    ["hw_snowstorm_ushanka"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_snowstorm_ushanka.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.12, -1, 0), Angle(0, -82.3, -90), 0.971},
        fempos = {Vector(1.2, -0.57, 0), Angle(0, -83.8, -90), 1.057},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        fit = "cover",
        name = "Snowstorm Ushanka",
    },

    ["cap_bear_black"] = {
        model = "models/eft/headwear/cap_bear_black.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.02, -1.2, 0), Angle(0, -74.1, -90), 0.971},
        fempos = {Vector(0.98, -1.36, 0), Angle(0, -73.1, -90), 0.991},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "BEAR Cap (Black)",
    },

    ["cap_bear_green"] = {
        model = "models/eft/headwear/cap_bear_green.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.02, -1.2, 0), Angle(0, -74.1, -90), 0.971},
        fempos = {Vector(0.98, -1.36, 0), Angle(0, -73.1, -90), 0.991},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "BEAR Cap (Green)",
    },

    ["cap_mhs"] = {
        model = "models/eft/headwear/cap_mhs.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.97, -0.79, 0), Angle(0, -77.9, -90), 0.976},
        fempos = {Vector(0.92, -0.94, 0), Angle(0, -76.9, -90), 0.996},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "EMERCOM Cap",
    },

    ["cap_police"] = {
        model = "models/eft/headwear/cap_police.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.02, -1.02, 0), Angle(0, -83.5, -90), 0.974},
        fempos = {Vector(0.97, -1.18, 0), Angle(0, -82.5, -90), 0.994},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Police Cap",
    },

    ["cap_scav"] = {
        model = "models/eft/headwear/cap_scav.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.26, -0.75, 0), Angle(0, -82.6, -90), 0.991},
        fempos = {Vector(1.21, -0.9, 0), Angle(0, -81.6, -90), 1.011},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Scav Cap",
    },

    ["cap_usec_black"] = {
        model = "models/eft/headwear/cap_usec_black.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.02, -1.2, 0), Angle(0, -74.1, -90), 0.971},
        fempos = {Vector(0.98, -1.36, 0), Angle(0, -73.1, -90), 0.991},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "USEC Cap (Black)",
    },

    ["cap_usec_tan"] = {
        model = "models/eft/headwear/cap_usec_tan.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.02, -1.2, 0), Angle(0, -74.1, -90), 0.971},
        fempos = {Vector(0.98, -1.36, 0), Angle(0, -73.1, -90), 0.991},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "USEC Cap (Tan)",
    },

    ["head_bandana"] = {
        model = "models/eft/headwear/head_bandana.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.04, -1.14, 0), Angle(0, -74.5, -90), 1},
        fempos = {Vector(1, -1.3, 0), Angle(0, -73.5, -90), 1.021},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Green Bandana",
    },

    ["head_beret_blk"] = {
        model = "models/eft/headwear/head_beret_blk.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.27, -1.71, 0), Angle(0, -72.7, -90), 1.079},
        fempos = {Vector(0.22, -1.89, 0), Angle(0, -71.7, -90), 1.101},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Beret (Black)",
    },

    ["head_beret_blue"] = {
        model = "models/eft/headwear/head_beret_blue.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.27, -1.71, 0), Angle(0, -72.7, -90), 1.079},
        fempos = {Vector(0.22, -1.89, 0), Angle(0, -71.7, -90), 1.101},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Beret (Blue)",
    },

    ["head_beret_od"] = {
        model = "models/eft/headwear/head_beret_od.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.27, -1.71, 0), Angle(0, -72.7, -90), 1.079},
        fempos = {Vector(0.22, -1.89, 0), Angle(0, -71.7, -90), 1.101},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Beret (Olive)",
    },

    ["head_bomber"] = {
        model = "models/eft/headwear/head_bomber.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.78, -0.62, 0), Angle(0, -103.9, -90), 1.041},
        fempos = {Vector(0.72, -0.77, 0), Angle(0, -102.9, -90), 1.063},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Tall Striped Beanie",
    },

    ["head_claus"] = {
        model = "models/eft/headwear/head_claus.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.1, -0.73, 0), Angle(0, -70.7, -90), 0.883},
        fempos = {Vector(2.07, -0.86, 0), Angle(0, -69.7, -90), 0.901},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Santa Hat",
    },

    ["head_cowboy"] = {
        model = "models/eft/headwear/head_cowboy.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.93, -0.98, 0), Angle(0, -77.8, -90), 0.967},
        fempos = {Vector(0.88, -1.14, 0), Angle(0, -76.8, -90), 0.987},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Canvas Cowboy Hat",
    },

    ["head_dedmoroz"] = {
        model = "models/eft/headwear/head_dedmoroz.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.9, -0.84, 0), Angle(0, -77.1, -90), 0.89},
        fempos = {Vector(1.87, -0.98, 0), Angle(0, -76.1, -90), 0.908},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Ded Moroz Hat",
    },

    ["head_doorkicker"] = {
        model = "models/eft/headwear/head_doorkicker.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.18, -1.27, 0), Angle(0, -68.1, -90), 0.963},
        fempos = {Vector(1.14, -1.43, 0), Angle(0, -67.1, -90), 0.983},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Desert Camo Boonie Hat",
    },

    ["head_fleece"] = {
        model = "models/eft/headwear/head_fleece.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.98, -0.52, 0), Angle(0, -80, -90), 0.92},
        fempos = {Vector(1.94, -0.65, 0), Angle(0, -79, -90), 0.939},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Fleece Beanie",
    },

    ["head_knitcap"] = {
        model = "models/eft/headwear/head_knitcap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.73, -0.78, 0), Angle(0, -76, -90), 0.944},
        fempos = {Vector(1.69, -0.92, 0), Angle(0, -75, -90), 0.964},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Knit Cap",
    },

    ["head_kotton"] = {
        model = "models/eft/headwear/head_kotton.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.82, -0.66, 0), Angle(0, -76.6, -90), 0.924},
        fempos = {Vector(1.78, -0.79, 0), Angle(0, -75.6, -90), 0.943},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Dark Gray Beanie",
    },

    ["head_leather_cap"] = {
        model = "models/eft/headwear/head_leather_cap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.17, -0.88, 0), Angle(0, -80, -90), 0.931},
        fempos = {Vector(1.12, -1.03, 0), Angle(0, -79, -90), 0.95},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Leather Cap",
    },

    ["head_military_hat"] = {
        model = "models/eft/headwear/head_military_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.67, -1.01, 0), Angle(0, -81.5, -90), 0.99},
        fempos = {Vector(0.62, -1.17, 0), Angle(0, -80.5, -90), 1.01},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (Green Camo)",
    },

    ["head_military2_black"] = {
        model = "models/eft/headwear/head_military2_black.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.72, -1, 0), Angle(0, -81.2, -90), 0.961},
        fempos = {Vector(0.67, -1.16, 0), Angle(0, -80.2, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (Black)",
    },

    ["head_military2_brown"] = {
        model = "models/eft/headwear/head_military2_brown.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.72, -1, 0), Angle(0, -81.2, -90), 0.961},
        fempos = {Vector(0.67, -1.16, 0), Angle(0, -80.2, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (Brown)",
    },

    ["head_military2_cadpat"] = {
        model = "models/eft/headwear/head_military2_cadpat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.72, -1, 0), Angle(0, -81.2, -90), 0.961},
        fempos = {Vector(0.67, -1.16, 0), Angle(0, -80.2, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (CADPAT)",
    },

    ["head_military2_flora"] = {
        model = "models/eft/headwear/head_military2_flora.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.72, -1, 0), Angle(0, -81.2, -90), 0.961},
        fempos = {Vector(0.67, -1.16, 0), Angle(0, -80.2, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (Flora)",
    },

    ["head_military2_sand"] = {
        model = "models/eft/headwear/head_military2_sand.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.72, -1, 0), Angle(0, -81.2, -90), 0.961},
        fempos = {Vector(0.67, -1.16, 0), Angle(0, -80.2, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (Sand)",
    },

    ["head_military2_ucp"] = {
        model = "models/eft/headwear/head_military2_ucp.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.71, -1, 0), Angle(0, -81.1, -90), 0.961},
        fempos = {Vector(0.66, -1.16, 0), Angle(0, -80.1, -90), 0.981},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Patrol Cap (UCP)",
    },

    ["head_panama"] = {
        model = "models/eft/headwear/head_panama.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.3, -1.35, 0), Angle(0, -79.2, -90), 1.003},
        fempos = {Vector(0.24, -1.53, 0), Angle(0, -78.2, -90), 1.024},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Khaki Boonie Hat",
    },

    ["head_panama_jackpyke"] = {
        model = "models/eft/headwear/head_panama_jackpyke.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.62, -1.09, 0), Angle(0, -66.5, -90), 0.919},
        fempos = {Vector(2.32, -0.38, 0), Angle(0, -80, -90), 1.069},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        fit = "cover",
        name = "Leafy Camo Hood",
    },

    ["head_panama_stichprofi"] = {
        model = "models/eft/headwear/head_panama_stichprofi.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.15, -1.02, 0), Angle(0, -77.9, -90), 0.935},
        fempos = {Vector(1.11, -1.17, 0), Angle(0, -76.9, -90), 0.954},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Leafy Camo Boonie Hat",
    },

    ["head_pompon"] = {
        model = "models/eft/headwear/head_pompon.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.79, -0.49, 0), Angle(0, -85.9, -90), 0.922},
        fempos = {Vector(1.75, -0.62, 0), Angle(0, -84.9, -90), 0.941},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Pompon Beanie",
    },

    ["head_slots"] = {
        model = "models/eft/headwear/head_slots.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.55, -1.13, 0), Angle(0, -80.5, -90), 0.944},
        fempos = {Vector(1.07, -0.63, 0), Angle(0, -79, -90), 1.077},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        fit = "cover",
        name = "Camo Winter Hood",
    },

    ["head_uf_pro"] = {
        model = "models/eft/headwear/head_uf_pro.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.97, -0.33, 0), Angle(0, -82, -90), 0.969},
        fempos = {Vector(1.93, -0.45, 0), Angle(0, -81, -90), 0.989},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Green Beanie",
    },

    ["head_ushanka"] = {
        model = "models/eft/headwear/head_ushanka.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.24, -0.66, 0), Angle(0, -68.4, -90), 0.949},
        fempos = {Vector(1.19, -0.8, 0), Angle(0, -67.4, -90), 0.969},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        name = "Black Ushanka",
    },

    ["glasses_aoron"] = {
        model = "models/eft/eyewear/glasses_aoron.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.8, -1.47, 0), Angle(0, -70.9, -90), 0.915},
        fempos = {Vector(0.99, -0.65, 0), Angle(0, -76.5, -90), 0.898},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Aoron Glasses",
    },

    ["glasses_aviator"] = {
        model = "models/eft/eyewear/glasses_aviator.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.91, -0.97, 0), Angle(0, -70, -90), 0.955},
        fempos = {Vector(1.13, -0.63, 0), Angle(0, -74, -90), 0.945},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Aviator Glasses",
    },

    ["glasses_duduma"] = {
        model = "models/eft/eyewear/glasses_duduma.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.91, -1.29, 0), Angle(0, -69.9, -90), 0.937},
        fempos = {Vector(0.72, -1.19, 0), Angle(0, -64.9, -90), 0.91},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Duduma Glasses",
    },

    ["glasses_ess"] = {
        model = "models/eft/eyewear/glasses_ess.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.74, -1.5, 0), Angle(0, -65.1, -90), 0.922},
        fempos = {Vector(1.04, -1.07, 0), Angle(0, -71.6, -90), 0.909},
        skin = 0,
        norender = true,
        placement = "face",
        name = "ESS Glasses",
    },

    ["glasses_gascan"] = {
        model = "models/eft/eyewear/glasses_gascan.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.69, -1.5, 0), Angle(0, -68, -90), 0.912},
        fempos = {Vector(0.67, -1.1, 0), Angle(0, -69.8, -90), 0.9},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Gascan Glasses",
    },

    ["glasses_johnb"] = {
        model = "models/eft/eyewear/glasses_johnb.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.75, -1.51, 0), Angle(0, -66.5, -90), 0.927},
        fempos = {Vector(0.93, -1.33, 0), Angle(0, -70.1, -90), 0.914},
        skin = 0,
        norender = true,
        placement = "face",
        name = "JohnB Glasses",
    },

    ["glasses_m_frame"] = {
        model = "models/eft/eyewear/glasses_m_frame.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.76, -1.27, 0), Angle(0, -67.1, -90), 0.952},
        fempos = {Vector(0.62, -1.25, 0), Angle(0, -64.6, -90), 0.938},
        skin = 0,
        norender = true,
        placement = "face",
        name = "M-Frame Glasses",
    },

    ["glasses_npp"] = {
        model = "models/eft/eyewear/glasses_npp.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.89, -1.5, 0), Angle(0, -69.1, -90), 0.924},
        fempos = {Vector(0.9, -1.48, 0), Angle(0, -69, -90), 0.901},
        skin = 0,
        norender = true,
        placement = "face",
        name = "NPP Glasses",
    },

    ["glasses_oakley"] = {
        model = "models/eft/eyewear/glasses_oakley.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.9, -1.31, 0), Angle(0, -69.2, -90), 0.929},
        fempos = {Vector(0.87, -1.21, 0), Angle(0, -68.3, -90), 0.904},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Oakley Glasses",
    },

    ["glasses_proximity"] = {
        model = "models/eft/eyewear/glasses_proximity.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.55, -1.41, 0), Angle(0, -62.3, -90), 0.941},
        fempos = {Vector(1.17, -0.77, 0), Angle(0, -75.1, -90), 0.928},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Proximity Glasses",
    },

    ["glasses_rayban"] = {
        model = "models/eft/eyewear/glasses_rayban.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.9, -1.48, 0), Angle(0, -69.4, -90), 0.93},
        fempos = {Vector(1.29, -0.89, 0), Angle(0, -76.9, -90), 0.892},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Ray-Ban Glasses",
    },

    ["glasses_tactical"] = {
        model = "models/eft/eyewear/glasses_tactical.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(1.51, -1.67, 0), Angle(0, -58.6, -90), 0.896},
        fempos = {Vector(0.89, -1.19, 0), Angle(0, -68.2, -90), 0.903},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Tactical Glasses",
    },

    ["eyeglasses"] = {
        model = "models/captainbigbutt/skeyler/accessories/glasses01.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.81, -2.87, 0), Angle(0, -66.8, -90), 0.899},
        fempos = {Vector(1.97, -2.68, 0), Angle(0, -73.2, -90), 0.88},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Glasses"
    },

    ["bugeye sunglasses"] = {
        model = "models/captainbigbutt/skeyler/accessories/glasses04.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.02, -3.42, 0), Angle(0, -63, -90), 0.889},
        fempos = {Vector(1.9, -3.06, 0), Angle(0, -64.1, -90), 0.86},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Bugeye Sunglasses"
    },

    ["aviators"] = {
        model = "models/arctic_nvgs/aviators.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.6, 0.1, 0), Angle(0, -80.9, -90), 1.02},
        fempos = {Vector(-0.01, 0.69, 0), Angle(0, -84.7, -90), 0.995},
        skin = 0,
        norender = true,
        placement = "face",
        vpos = Vector(0,0,0),
        name = "Aviators"
    },

    ["nerd glasses"] = {
        model = "models/gmod_tower/klienerglasses.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.54, -2.24, 0), Angle(0, -75.5, -90), 1.053},
        fempos = {Vector(2.29, -1.94, 0), Angle(0, -84.1, -90), 1.042},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Nerd Glasses"
    },

    ["headphones"] = {
        model = "models/gmod_tower/headphones.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.15, -0.91, 0), Angle(0, -74.3, -90), 0.828},
        fempos = {Vector(2.03, -0.89, 0), Angle(0, -79.7, -90), 0.801},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Headphones"
    },

    ["baseball cap"] = {
        model = "models/gmod_tower/jaseballcap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.88, 0.02, 0), Angle(0, -75.3, -90), 1.101},
        fempos = {Vector(3.87, -0.06, 0), Angle(0, -74.3, -90), 1.124},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Baseball Cap"
    },

    ["fedora"] = {
        model = "models/captainbigbutt/skeyler/hats/fedora.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.13, -0.05, 0), Angle(0, -73, -90), 0.711},
        fempos = {Vector(4.13, -0.13, 0), Angle(0, -72, -90), 0.726},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Classic Fedora"
    },

    ["stetson"] = {
        model = "models/captainbigbutt/skeyler/hats/cowboyhat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.81, 0.38, 0), Angle(0, -58.3, -90), 0.739},
        fempos = {Vector(4.82, 0.32, 0), Angle(0, -57.3, -90), 0.754},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Stetson"
    },

    ["straw hat"] = {
        model = "models/captainbigbutt/skeyler/hats/strawhat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.73, -0.37, 0), Angle(0, -66.3, -90), 0.819},
        fempos = {Vector(3.73, -0.46, 0), Angle(0, -65.3, -90), 0.836},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Straw Hat"
    },

    ["sun hat"] = {
        model = "models/captainbigbutt/skeyler/hats/sunhat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.65, 1.57, 0), Angle(0, -86.7, -90), 0.779},
        fempos = {Vector(2.59, 1.5, 0), Angle(0, -85.7, -90), 0.795},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Sun Hat"
    },

    ["bling cap"] = {
        model = "models/captainbigbutt/skeyler/hats/zhat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.76, -0.19, 0), Angle(0, -76.8, -90), 0.764},
        fempos = {Vector(2.73, -0.3, 0), Angle(0, -75.8, -90), 0.78},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Black and Gold Baseball Cap",
    },

    ["top hat"] = {
        model = "models/player/items/humans/top_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0,-1.5,0),Angle(0,-80,-90), 1},
        fempos = {Vector(-0.8,-1.8,0),Angle(0,-80,-90), 1},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Top Hat"
    },

    ["backpack"] = {
        model = "models/makka12/bag/jag.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-3,0,0),Angle(0,90,90),.75},
        fempos = {Vector(-3,-1,0),Angle(0,90,90),.6},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Backpack"
    },

    ["backpack hellokitty"] = {
        model = "models/gleb/backpack_pink.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.5,5,0),Angle(0,80,90),1},
        fempos = {Vector(-7.36, 2.73, -0.01), Angle(0, 83.1, 90), 0.861},
        skin = 0,
        norender = false,
        placement = "spine",
        vpos = Vector(0,0,0),
        name = "HelloKitty Backpack"
    },

    ["kickme sticker"] = {
        model = "models/gleb/kickme.mdl",
        bone = "ValveBiped.Bip01_Pelvis",
        malepos = {Vector(0,4,-6.8),Angle(-75,-90,0),1},
        fempos = {Vector(0,4,-5.8),Angle(-65,-90,0),1},
        skin = 0,
        norender = false,
        placement = "spine",
        bonemerge = true,
        name = "KickMe Sticker"
    },

    ["nerd tooths"] = {
        model = "models/gleb/nerd.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.2, -0.5, 0), Angle(0, -84.8, -90), 0.984},
        fempos = {Vector(1.82, -0.67, 0), Angle(0, -85.1, -90), 0.919},
        skin = 0,
        norender = true,
        placement = "spine",
        fit = "mask",
        bonemerge = true,
        name = "Nerd Teeth"
    },

    ["purse"] = {
        model = "models/props_c17/BriefCase001a.mdl",
        bone = "ValveBiped.Bip01_Spine1",
        malepos = {Vector(-7,1,7),Angle(0,90,100),.5},
        fempos = {Vector(-7,0,7),Angle(0,90,100),.5},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Purse"
    },
    --CAPS
    ["zcity cap"] = {
        model = "models/gleb/zcap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 0,
        norender = true,
        placement = "head",
        name = "ZCITY Baseball Cap"
    },

    ["gray cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Dark Gray Baseball Cap"
    },

    ["light gray cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 2,
        norender = true,
        placement = "head",
        name = "Light Gray Baseball Cap"
    },

    ["white cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 3,
        norender = true,
        placement = "head",
        name = "White Baseball Cap"
    },

    ["green cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 4,
        norender = true,
        placement = "head",
        name = "Green Baseball Cap"
    },

    ["dark green cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 5,
        norender = true,
        placement = "head",
        name = "Dark Green Baseball Cap"
    },

    ["brown cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 6,
        norender = true,
        placement = "head",
        name = "Brown Baseball Cap"
    },

    ["blue cap"] = {
        model = "models/modified/hat07.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.61, 0.46, 0), Angle(180, 108.7, 90), 0.961},
        fempos = {Vector(3.59, 0.38, 0), Angle(180, 109.7, 90), 0.981},
        skin = 7,
        norender = true,
        placement = "head",
        name = "Blue Baseball Cap"
    },
    -- FaceMasks
    ["bandana"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 0,
        bSetColor = true,
        vecColorOveride = Vector(0.2,0.2,0.2),
        norender = true,
        placement = "face",
        fit = "mask",
        ScreenSpaceEffects = function()
            -- DrawColorModify(AviatorColor)
            surface.SetMaterial(bandanamat)
            surface.SetDrawColor(255,255,255)
            surface.DrawTexturedRect(-1,0,ScrW()*1.01,ScrH()*1.2)
         end,
        vpos = Vector(0,0,63),
        name = "Bandana"
    },

    ["bandana colorable"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "face",
        fit = "mask",
        ScreenSpaceEffects = function()
            -- DrawColorModify(AviatorColor)
            surface.SetMaterial(bandanamat)
            surface.SetDrawColor(255,255,255)
            surface.DrawTexturedRect(-1,0,ScrW()*1.01,ScrH()*1.2)
         end,
        vpos = Vector(0,0,63),
        name = "Bandana colorable"
    },

	-- cs stuff
    ["arctic_balaclava"] = {
        model = "models/d/balaklava/arctic_reference.mdl",
        femmodel = "models/distac/feminine_mask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-68.25, -12.42, 0), Angle(0, -80.3, -90), 1.068},
        fempos = {Vector(-71.34, -4.32, 0), Angle(0, -86.7, -90), 1.136},
        skin = 0,
        norender = true,
        placement = "face",
        fit = "cover",
        vpos = Vector(0,0,63),
        name = "Arctic Balaclava"
    },

    ["phoenix_balaclava"] = {
        model = "models/d/balaklava/phoenix_balaclava.mdl",
        femmodel = "models/distac/feminine_mask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-67.7, -12.14, 0), Angle(0, -80.4, -90), 1.059},
        fempos = {Vector(-71.34, -4.32, 0), Angle(0, -86.7, -90), 1.136},
        skin = 0,
        norender = true,
        placement = "face",
        fit = "cover",
        vpos = Vector(0,0,65),
        name = "Phoenix Balaclava"
    },
   	--[[
	["hood_balaclava"] = {
        model = "models/balaclava_hood/balaclava_hood.mdl",
        femmodel = "models/distac/feminine_mask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-27,-5,0),Angle(180,100,90),1},
		fempos = {Vector(-0.6,-0.6,0),Angle(180,100,90),0.95},
        skin = 0,
        norender = true,
		placement = "head",
		vpos = Vector(-45,-45,0),
        name = "Hood Balaclava"
    },
	]]
    ["terrorist_band"] = {
        model = "models/distac/band_team.mdl",
        femmodel = "models/distac/band_team_f.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.6,-0.95,0),Angle(180,100,90),0.95},
        fempos = {Vector(-0.6,-0.6,0),Angle(180,100,90),0.95},
        skin = 0,
        disallowinappearance = true,
        bonemerge = true,
        needcoolRender = true,
        flex = true,
        name = "Terrorist Armband"
    },

    -- scarfs
    ["white scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 0,
        norender = false,
        vpos = Vector(0,0,20),
        placement = "torso",
        name = "White Scarf"
    },

    ["gray scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 1,
        norender = false,
        vpos = Vector(0,0,20),
        placement = "torso",
        name = "Gray Scarf"
    },

    ["black scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 2,
        norender = false,
        placement = "torso",
        vpos = Vector(0,0,20),
        name = "Black Scarf"
    },

    ["blue scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 3,
        norender = false,
        placement = "torso",
        vpos = Vector(0,0,20),
        name = "Blue Scarf"
    },

    ["red scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 4,
        norender = false,
        placement = "torso",
        vpos = Vector(0,0,20),
        name = "Red Scarf"
    },

    ["green scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 5,
        norender = false,
        placement = "torso",
        vpos = Vector(0,0,20),
        name = "Green Scarf"
    },

    ["pink scarf"] = {
        model = "models/sal/acc/fix/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18,8,0),Angle(0,75,90),1},
        fempos = {Vector(-16.32, 6.97, -0.07), Angle(0, 72.8, 90), 0.869},
        skin = 6,
        norender = false,
        placement = "torso",
        vpos = Vector(0,0,20),
        name = "Pink Scarf"
    },
    -- earmuffs
    ["red earmuffs"] = {
        model = "models/modified/headphones.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.76, -1.06, 0), Angle(180, 105.7, 90), 0.926},
        fempos = {Vector(1.72, -0.99, 0), Angle(180, 108.2, 90), 0.889},
        skin = 0,
        norender = true,
        placement = "ears",
        name = "Red Earmuffs"
    },

    ["pink earmuffs"] = {
        model = "models/modified/headphones.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.76, -1.06, 0), Angle(180, 105.7, 90), 0.926},
        fempos = {Vector(1.72, -0.99, 0), Angle(180, 108.2, 90), 0.889},
        skin = 1,
        norender = true,
        name = "Pink Earmuffs"
    },

    ["green earmuffs"] = {
        model = "models/modified/headphones.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.76, -1.06, 0), Angle(180, 105.7, 90), 0.926},
        fempos = {Vector(1.72, -0.99, 0), Angle(180, 108.2, 90), 0.889},
        skin = 2,
        norender = true,
        placement = "ears",
        name = "Green Earmuffs"
    },

    ["yellow earmuffs"] = {
        model = "models/modified/headphones.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.76, -1.06, 0), Angle(180, 105.7, 90), 0.926},
        fempos = {Vector(1.72, -0.99, 0), Angle(180, 108.2, 90), 0.889},
        skin = 3,
        norender = true,
        placement = "ears",
        name = "Yellow Earmuffs"
    },
    -- fedoras

    ["gray fedora"] = {
        model = "models/modified/hat01_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.61, -0.17, 0), Angle(180, 108.5, 90), 0.939},
        fempos = {Vector(2.58, -0.28, 0), Angle(180, 109.5, 90), 0.958},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Gray Fedora"
    },

    ["black fedora"] = {
        model = "models/modified/hat01_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.61, -0.17, 0), Angle(180, 108.5, 90), 0.939},
        fempos = {Vector(2.58, -0.28, 0), Angle(180, 109.5, 90), 0.958},
        skin = 1,
        norender = true,
        placement = "head",
        name = "Black Fedora"
    },

    ["white fedora"] = {
        model = "models/modified/hat01_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.61, -0.17, 0), Angle(180, 108.5, 90), 0.939},
        fempos = {Vector(2.58, -0.28, 0), Angle(180, 109.5, 90), 0.958},
        skin = 2,
        norender = true,
        placement = "head",
        name = "White Fedora"
    },

    ["beige fedora"] = {
        model = "models/modified/hat01_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.61, -0.17, 0), Angle(180, 108.5, 90), 0.939},
        fempos = {Vector(2.58, -0.28, 0), Angle(180, 109.5, 90), 0.958},
        skin = 3,
        norender = true,
        placement = "head",
        name = "Beige Fedora"
    },

    ["black/red fedora"] = {
        model = "models/modified/hat01_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.61, -0.17, 0), Angle(180, 108.5, 90), 0.939},
        fempos = {Vector(2.58, -0.28, 0), Angle(180, 109.5, 90), 0.958},
        skin = 5,
        norender = true,
        placement = "head",
        name = "Black and Red Fedora"
    },

    ["blue fedora"] = {
        model = "models/modified/hat01_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.61, -0.17, 0), Angle(180, 108.5, 90), 0.939},
        fempos = {Vector(2.58, -0.28, 0), Angle(180, 109.5, 90), 0.958},
        skin = 7,
        norender = true,
        placement = "head",
        name = "Blue Fedora"
    },
    -- beanies
    ["striped beanie"] = {
        model = "models/modified/hat03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.87, 0.05, 0), Angle(180, 107.8, 90), 0.99},
        fempos = {Vector(2.84, -0.05, 0), Angle(180, 108.8, 90), 1.01},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Red Striped Beanie"
    },
    ["periwinkle beanie"] = {
        model = "models/modified/hat03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.87, 0.05, 0), Angle(180, 107.8, 90), 0.99},
        fempos = {Vector(2.84, -0.05, 0), Angle(180, 108.8, 90), 1.01},
        skin = 1,
        norender = true,
        placement = "head",
        name = "Periwinkle Beanie"
    },

    ["fuschia beanie"] = {
        model = "models/modified/hat03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.87, 0.05, 0), Angle(180, 107.8, 90), 0.99},
        fempos = {Vector(2.84, -0.05, 0), Angle(180, 108.8, 90), 1.01},
        skin = 2,
        norender = true,
        placement = "head",
        name = "Crimson Beanie"
    },

    ["white beanie"] = {
        model = "models/modified/hat03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.87, 0.05, 0), Angle(180, 107.8, 90), 0.99},
        fempos = {Vector(2.84, -0.05, 0), Angle(180, 108.8, 90), 1.01},
        skin = 3,
        norender = true,
        placement = "head",
        name = "White Beanie"
    },

    ["gray beanie"] = {
        model = "models/modified/hat03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.87, 0.05, 0), Angle(180, 107.8, 90), 0.99},
        fempos = {Vector(2.84, -0.05, 0), Angle(180, 108.8, 90), 1.01},
        skin = 4,
        norender = true,
        placement = "head",
        name = "Gray Striped Beanie"
    },
    -- backpacks
    ["large red backpack"] = {
        model = "models/modified/backpack_1.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.5,5.2,0),Angle(0,80,90),1},
        fempos = {Vector(-7.38, 2.78, -0.01), Angle(0, 83.6, 90), 0.858},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Large Red Backpack"
    },

    ["large gray backpack"] = {
        model = "models/modified/backpack_1.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.5,5.2,0),Angle(0,80,90),1},
        fempos = {Vector(-7.38, 2.78, -0.01), Angle(0, 83.6, 90), 0.858},
        skin = 1,
        norender = false,
        placement = "spine",
        name = "Large Gray Backpack"
    },

    ["medium backpack"] = {
        model = "models/modified/backpack_3.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.5,4,0),Angle(0,80,90),1},
        fempos = {Vector(-8.12, 2.17, 0), Angle(0, 83.8, 90), 0.913},
        skin = 0,
        norender = false,
        placement = "spine",
        name = "Medium Backpack"
    },

    ["medium gray backpack"] = {
        model = "models/modified/backpack_3.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-7.5,4,0),Angle(0,80,90),1},
        fempos = {Vector(-8.12, 2.17, 0), Angle(0, 83.8, 90), 0.913},
        skin = 1,
        norender = false,
        placement = "spine",
        name = "Medium Gray Backpack"
    },

    ["monokl"] = {
        model = "models/distac/monokl.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-62.41, -10.53, 0), Angle(0, -81.2, -90), 0.981},
        fempos = {Vector(-62.32, -9.3, 0), Angle(0, -82.3, -90), 0.977},
        skin = 0,
        norender = true,
        placement = "face",
        fit = "mask",
        vpos = Vector(0,0,69),
        name = "Monocle"
    },

    ["china hat"] = {
        model = "models/distac/china_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.89, -1.2, 0), Angle(180, 84, 90), 1.039},
        fempos = {Vector(2.88, -1.33, 0), Angle(180, 85, 90), 1.06},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        vpos = Vector(0,0,0),
        name = "Conical Straw Hat"
    },

    ["helicopter cap"] = {
        model = "models/distac/cap_helecopterkid.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-68.65, -21.5, 0), Angle(180, 106.1, 90), 1.094},
        fempos = {Vector(-70.78, -23.35, 0), Angle(180, 107.1, 90), 1.117},
        skin = 0,
        norender = true,
        bonemerge = true,
        placement = "head",
        vpos = Vector(0,0,69),
        name = "Propeller Cap"
    },

    ["welding glasses"] = {
        model = "models/distac/glassis_welding glasses.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-65.6, -12.6, 0), Angle(0, -79.8, -90), 1.031},
        fempos = {Vector(-67.5, -12.47, 0), Angle(0, -80.2, -90), 1.059},
        skin = 0,
        norender = true,
        placement = "face",
        vpos = Vector(0,0,69),
        name = "Welding Glasses"
    },

    ["big glasses"] = {
        model = "models/distac/big_ahhh_glassis.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.5, -11.39, 0), Angle(0, -80.6, -90), 1.013},
        fempos = {Vector(-65.1, -17.48, 0), Angle(0, -75.4, -90), 1.036},
        skin = 0,
        norender = true,
        placement = "face",
        flex = true,
        vpos = Vector(0,0,69),
        name = "Big Glasses"
    },

    ["glasses with nose"] = {
        model = "models/distac/glasses_with_mustache.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-61.99, -12.13, 0), Angle(0, -79.6, -90), 0.978},
        fempos = {Vector(-60.05, -11.37, 0), Angle(0, -80.2, -90), 0.946},
        skin = 0,
        norender = true,
        placement = "face",
        flex = true,
        vpos = Vector(0,0,69),
        name = "GLASSES WITH MUSTACHE MEM"
    },

    ["glasses fmf"] = {
        model = "models/distac/street_kid_fmf.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-62.39, -11.43, 0), Angle(0, -80.4, -90), 0.982},
        fempos = {Vector(-65.97, -19.51, 0), Angle(0, -73.9, -90), 1.055},
        skin = 0,
        norender = true,
        placement = "face",
        flex = true,
        vpos = Vector(0,0,69),
        name = "FMF Glasses"
    },

    ["warmcap"] = {
        model = "models/distac/warmcap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-66.67, -9.72, 0), Angle(0, -81.9, -90), 1.042},
        fempos = {Vector(-72.06, -9.62, 0), Angle(0, -82.2, -90), 1.119},
        skin = 0,
        norender = true,
        placement = "head",
        flex = true,
        vpos = Vector(0,0,69),
        name = "Warmcap"
    },
    -- SCUGS!!!
    ["slugcat"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "0",
        vpos = Vector(0,0,0),
        name = "Slugcat Survivor"
    },
    ["slugcat monk"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.6,5,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "1",
        vpos = Vector(0,0,0),
        name = "Slugcat Monk"
    },
    ["slugcat gourmand"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "2",
        vpos = Vector(0,0,0),
        name = "Slugcat Gourmand"
    },
    ["slugcat arti"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "3",
        vpos = Vector(0,0,0),
        name = "Slugcat Artificer"
    },
    ["slugcat rivulet"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "4",
        vpos = Vector(0,0,0),
        name = "Slugcat WetMouse"
    },
    ["slugcat speermaster"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "5",
        vpos = Vector(0,0,0),
        name = "Slugcat Spearmaster"
    },
    ["slugcat saint"] = {
        model = "models/salat_port/slugcat_figure.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "spine",
        bodygroups = "6",
        vpos = Vector(0,0,0),
        name = "Slugcat Saint"
    },
    ["pinklizard"] = {
        model = "models/zcity/lizard.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(2,1,-6),Angle(100,0,0),1},
        fempos = {Vector(1,0,-5),Angle(70,180,180),1},
        skin = 0,
        placement = "spine",
        vpos = Vector(0,0,0),
        name = "Pink Lizard"
    },
    ["headband"] = {
        model = "models/distac/headband.mdl",
        femmodel = "models/distac/headband_f.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-66.77, -16.33, 0), Angle(0, -77.1, -90), 1.056},
        fempos = {Vector(-70.38, -15.97, 0), Angle(0, -77.7, -90), 1.136},
        skin = 0,
        placement = "head",
        norender = true,
        vpos = Vector(0,0,69),
        name = "Headband"
    },
    ["occluder"] = {
        model = "models/distac/occluder.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-66.94, -11.25, 0), Angle(0, -81, -90), 1.048},
        fempos = {Vector(-69.27, -9.56, 0), Angle(0, -82.4, -90), 1.082},
        skin = 1,
        norender = true,
        placement = "face",
        fit = "mask",
        vpos = Vector(0,0,69),
        name = "Occluder"
    },
    ["shapka ushanka"] = {
        model = "models/distac/shapka_ushanka.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-59.77, -17.27, 0), Angle(0, -74.9, -90), 0.96},
        fempos = {Vector(-62.77, -18.68, 0), Angle(0, -74.1, -90), 1.006},
        skin = 0,
        norender = true,
        placement = "head",
        vpos = Vector(0,0,69),
        name = "Soviet Ushanka"
    },
    ["cap gop"] = {
        model = "models/distac/cap_gop.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-69.3, -2.97, 0), Angle(0, -88.2, -90), 1.064},
        fempos = {Vector(-74.58, -0.71, 0), Angle(0, -90.3, -90), 1.141},
        skin = 0,
        norender = true,
        placement = "head",
        vpos = Vector(0,0,69),
        name = "Gopnik Cap"
    },
    ["glasses viktor"] = {
        model = "models/distac/viktor.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-63.18, -9.8, 0), Angle(0, -81.9, -90), 0.991},
        fempos = {Vector(-68.36, -11.89, 0), Angle(0, -80.4, -90), 1.072},
        skin = 0,
        norender = true,
        placement = "face",
        vpos = Vector(0,0,69),
        name = "Viktor Glasses"
    },
    ["glasses folding"] = {
        model = "models/distac/folding.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-65.94, -10.19, 0), Angle(0, -81.8, -90), 1.034},
        fempos = {Vector(-68.93, -18, 0), Angle(0, -75.8, -90), 1.093},
        skin = 0,
        norender = true,
        placement = "face",
        vpos = Vector(0,0,69),
        name = "Folding Glasses"
    },
    ["headband kamikadze"] = {
        model = "models/distac/headband.mdl",
        femmodel = "models/distac/headband_f.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        placement = "head",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,69),
        name = "Kamikaze Headband"
    },
    ["mfdoom mask"] = {
        model = "models/distac/mfdoom.mdl",
        femmodel = "models/distac/mfdoom.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.54, -14.16, 0), Angle(0, -78.3, -90), 1.018},
        fempos = {Vector(-69.11, -16.7, 0), Angle(0, -76.8, -90), 1.092},
        skin = 1,
        placement = "face",
        fit = "mask",
        norender = true,
        vpos = Vector(0,0,69),
        name = "MF Doom Mask"
    },
    ["anon mask"] = {
        model = "models/rawjesus/wear/anon.mdl",
        femmodel = "models/rawjesus/wear/anon.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-0.07, -1.21, 0), Angle(180, 105.5, 90), 0.916},
        fempos = {Vector(-0.9, -0.82, 0), Angle(180, 99.8, 90), 0.898},
        skin = 0,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Anonymous Mask"
    },
    ["hockey mask"] = {
        model = "models/rawjesus/wear/jason.mdl",
        femmodel = "models/rawjesus/wear/jason.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.31, -0.77, 0), Angle(180, 102, 90), 0.991},
        fempos = {Vector(-0.58, -0.55, 0), Angle(180, 100.4, 90), 0.982},
        skin = 0,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Hockey Mask"
    },

    ["hood"] = {
        model = "models/distac/kapishon2.mdl",
        femmodel = "models/distac/kapishon2_f.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = function(ent) 
            local colthes = IsValid(ent) and ent.GetNWString and ent:GetNWString("Colthesmain","normal") or ""
            --print(colthes == "cold" and 0 or 1)
            return colthes == "cold" and 0 or 1
        end,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = true,
        vpos = Vector(0,0,69),
        name = "Hood"
    },

    ["christmas hat"] = {
        model = "models/grinchfox/head_wear/christmas_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.51, -0.61, 0.21), Angle(180, 101.1, 90), 1.025},
        fempos = {Vector(-0.58, -0.78, 0.21), Angle(180, 102.1, 90), 1.046},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = true,
        name = "Colorable Santa Hat"
    },
    ["cap deeper"] = {
        model = "models/grinchfox/head_wear/caphat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.27, 0.09, 0), Angle(0, -89.9, -90), 1.036},
        fempos = {Vector(-0.9, 0.2, 0), Angle(0, -88.5, -90), 1.056},
        skin = 7,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Pine Tree Cap"
    },

    ["cap nurse"] = {
        model = "models/grinchfox/head_wear/caphat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.27, 0.09, 0), Angle(0, -89.9, -90), 1.036},
        fempos = {Vector(-0.9, 0.2, 0), Angle(0, -88.5, -90), 1.056},
        skin = 9,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Nurse Cap"
    },

	["cap payot"] = {
        model = "models/grinchfox/head_wear/jewhat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-0.31, -0.54, 0), Angle(0, -84.6, -90), 1.058},
        fempos = {Vector(-1.41, -0.73, 0), Angle(0, -83.6, -90), 1.08},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Black Hat with Payot"
    },

	["burger king crown"] = {
        model = "models/roblox_assets/burger_king_crown.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(6.98, 0.52, 0), Angle(-90, -69.6, -90), 0.738},
        fempos = {Vector(6.01, 0.49, 0), Angle(-90, -68.6, -90), 0.753},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Burger King Crown"
    },

    ["deal glasses"] = {
        model = "models/grinchfox/head_wear/dealglasses_fix.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.25, -0.3, 0), Angle(0, -85.8, -90), 1.084},
        fempos = {Vector(-0.72, 0.01, 0), Angle(0, -87.3, -90), 1.077},
        skin = 0,
        placement = "face",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "DealGlasses™"
    },

    ["cool glasses"] = {
        model = "models/grinchfox/head_wear/fancyglasses2.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.2, -0.19, 0), Angle(0, -82.9, -90), 1.047},
        fempos = {Vector(-0.65, 0, 0), Angle(0, -85.5, -90), 1.021},
        skin = 0,
        placement = "face",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Fancy Glasses"
    },

    ["retro glasses"] = {
        model = "models/grinchfox/head_wear/fancyglasses3.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.55, 0.06, 0), Angle(0, -87.8, -90), 1.056},
        fempos = {Vector(-0.57, 0.19, 0), Angle(0, -87.4, -90), 1.028},
        skin = 0,
        placement = "face",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Retro Glasses"
    },

    ["tophat white"] = {
        model = "models/grinchfox/head_wear/tophat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.91, -0.28, 0), Angle(0, -84.4, -90), 1.006},
        fempos = {Vector(-0.17, -0.44, 0), Angle(0, -83.4, -90), 1.027},
        skin = 1,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "White Top Hat"
    },

    ["bandana groove"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 3,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,63),
        name = "Groove Bandana"
    },

    ["bandana crips"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 1,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,63),
        name = "Crips Bandana"
    },

    ["bandana white"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 0,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,63),
        name = "White Bandana"
    },

    ["bandana ghost"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 10,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,63),
        name = "Ghost Bandana"
    },

    ["bandana hm"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 11,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,63),
        name = "HM Bandana"
    },

    ["bandana evil"] = {
        model = "models/fix/grinchfox/gangwrap/gangwrap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-64.88, -11.53, 0), Angle(90, 9.4, 0), 1.018},
        fempos = {Vector(-64.08, -14.09, 0), Angle(90, 11.8, 0), 1.01},
        skin = 5,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,63),
        name = "Evil (evil) Bandana"
    },

    ["baseball hub"] = {
        model = "models/grinchfox/head_wear/baseballhat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-0.03, -0.34, 0), Angle(0, -84.9, -90), 1.092},
        fempos = {Vector(-1.13, -0.52, 0), Angle(0, -83.9, -90), 1.115},
        skin = 6,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = false,
        vpos = Vector(0,0,5),
        name = "Black and Orange Baseball Cap"
    },

    ["leather bag"] = {
        model = "models/distac/bag.mdl",
        femmodel = "models/distac/bagf.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 1,
        norender = false,
        placement = "torso",
        bonemerge = true,
        vpos = Vector(0,0,42),
        name = "Leather Bag"
    },

    ["starglassis"] = {
        model = "models/distac/starglassis.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-65.45, -0.77, 0), Angle(180, 90.3, 90), 1.021},
        fempos = {Vector(-71.32, -5.2, 0), Angle(180, 93.8, 90), 1.107},
        skin = 0,
        placement = "face",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,69),
        name = "Star Glassis"
    },

    ["cap brain"] = {
        model = "models/distac/cap_brain.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.31, 1.08, 0), Angle(180, 89.9, 90), 1.005},
        fempos = {Vector(-0.81, 0.94, 0), Angle(180, 90.9, 90), 1.026},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Brain Cap"
    },

    ["coolPro headphone"] = {
        model = "models/distac/headphone.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-60.34, -8.66, 0), Angle(0, -82.5, -90), 0.948},
        fempos = {Vector(-61.47, -9.57, 0), Angle(0, -81.8, -90), 0.965},
        skin = 0,
        placement = "head",
        norender = true,
        vpos = Vector(0,0,69),
        name = "Retro Headphones"
    },

    ["medieval hood"] = {
        model = "models/distac/kapishom_m.mdl",
        femmodel = "models/distac/kapishom_f.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.2,4.8,0),Angle(0,90,90),1},
        fempos = {Vector(-1.2,3.5,0),Angle(0,90,90),1},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        bSetColor = true,
        vpos = Vector(0,0,69),
        name = "Medieval Hood"
    },

    ["cap cool"] = {
        model = "models/distac/cap_brain.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.31, 1.08, 0), Angle(180, 89.9, 90), 1.005},
        fempos = {Vector(-0.81, 0.94, 0), Angle(180, 90.9, 90), 1.026},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        SubMat = "distac/41/cap_fire",
        name = "Flame Cap"
    },

    ["panama1"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_boonie_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.94, -0.36, 0), Angle(0, 119.4, 90), 0.961},
        fempos = {Vector(3.94, -0.45, 0), Angle(0, 120.4, 90), 0.981},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Black Boonie Hat"
    },

    ["backpacksurvivor"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bp_hunter_backpack.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-10.5,-5,0),Angle(0,80,90),1},
        fempos = {Vector(-8.43, -5.64, 0), Angle(0, 85.9, 90), 0.8},
        skin = 0,
        placement = "torso",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Survivor Backpack"
    },

    ["cowboyhattt"] = {
        model = "models/gruchk/jmod_dayz/hats/hw_cowboy_hat.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.61, -0.29, 0), Angle(0, 118.6, 90), 0.994},
        fempos = {Vector(4.62, -0.37, 0), Angle(0, 119.6, 90), 1.015},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Leather Cowboy Hat"
    },

    ["slingbag"] = {
        model = "models/gruchk/jmod_dayz/backpacks/bt_hip_pack.mdl",
        bone = "ValveBiped.Bip01_Pelvis",
        malepos = {Vector(1,-2,-1),Angle(2000,550,90),1},
        fempos = {Vector(1,-2,-1),Angle(2000,550,90),0.9},
        skin = 0,
        placement = "torso",
        norender = true,
        bonemerge = true,
        vpos = Vector(0,0,0),
        name = "Sling Bag"
    },

    ["roberrybag"] = {
        model = "models/robberybag/robberybag.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-17.5,6,0.5),Angle(0,80,95),0.9},
        fempos = {Vector(-18,6,0.5),Angle(0,80,95),0.85},
        skin = 0,
        placement = "torso",
        norender = true,
        bonemerge = true,
        vpos = Vector(4,0,4),
        name = "Roberry Bag"
    },

    ["baff"] = {
        model = "models/gaiter/gaiter.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-29.8, -6.72, 0.11), Angle(0, -79.9, 270), 1.109},
        fempos = {Vector(-30.79, -4.16, 0), Angle(0, -83.1, 270), 1.099},
        skin = 5,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,25),
        name = "gaiter"
    },

    ["balaclava1"] = {
        model = "models/balaclava_hood/balaclava_hood.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.24, -5.14, 0), Angle(0, -81.4, 270), 0.987},
        fempos = {Vector(-30.43, -5.62, 0), Angle(0, -79.8, 270), 1.105},
        skin = 8,
        placement = "head",
        fit = "cover",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,30),
        name = "Hooded Skull Balaclava"
    },

    ["balaclava2"] = {
        model = "models/balaclava_hood/balaclava_hood.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.24, -5.14, 0), Angle(0, -81.4, 270), 0.987},
        fempos = {Vector(-30.43, -5.62, 0), Angle(0, -79.8, 270), 1.105},
        skin = 0,
        placement = "head",
        fit = "cover",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,30),
        name = "Hooded Balaclava"
    },

    ["aviatorssew"] = {
        model = "models/aviators/aviators.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.38, -0.33, 0), Angle(0, -81.1, 270), 0.994},
        fempos = {Vector(-0.74, -0.31, 0), Angle(0, -79.1, 270), 0.975},
        skin = 5,
        placement = "face",
        norender = true,
        bonemerge = false,
        bSetColor = false,
        vpos = Vector(0,0,0),
        name = "Aviators New"
    },

    ["gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Black Sunglasses(GTA V)"
    },

    ["red_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 1,
        norender = true,
        placement = "face",
        name = "Red Sunglasses(GTA V)"
    },

    ["white_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 11,
        norender = true,
        placement = "face",
        name = "White Sunglasses(GTA V)"
    },

    ["purple_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 4,
        norender = true,
        placement = "face",
        name = "Purple Sunglasses(GTA V)"
    },

    ["orange_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 5,
        norender = true,
        placement = "face",
        name = "Orange waves Sunglasses(GTA V)"
    },

    ["blue_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 8,
        norender = true,
        placement = "face",
        name = "Blue Sunglasses(GTA V)"
    },

    ["purple2_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 7,
        norender = true,
        placement = "face",
        name = "Purple2 Sunglasses(GTA V)"
    },

    ["orange2_gtav_coolglasses"] = {
        model = "models/eyeglasses_03/eyeglasses_03.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.05, -0.54, 0), Angle(0, -79, -90), 0.987},
        fempos = {Vector(-0.24, -0.1, 0), Angle(0, -84.7, -90), 0.969},
        skin = 3,
        norender = true,
        placement = "face",
        name = "Orange waves 2 Sunglasses(GTA V)"
    },

    ["nerdglasses_gtavv"] = {
        model = "models/business_nerd_glasses_01/business_nerd_glasses_01.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.14, -0.42, 0), Angle(0, 102, -90), 1.019},
        fempos = {Vector(-0.65, -0.28, 0), Angle(0, 101.7, -90), 0.985},
        skin = 0,
        norender = true,
        placement = "face",
        name = "Nerd glasses(GTA V)"
    },

    ["fbla_nerdglasses_gtavv"] = {
        model = "models/business_nerd_glasses_01/business_nerd_glasses_01.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.14, -0.42, 0), Angle(0, 102, -90), 1.019},
        fempos = {Vector(-0.65, -0.28, 0), Angle(0, 101.7, -90), 0.985},
        skin = 4,
        norender = true,
        placement = "face",
        name = "Nerd glasses(Full White GTA V)"
    },

    ["fwhi_nerdglasses_gtavv"] = {
        model = "models/business_nerd_glasses_01/business_nerd_glasses_01.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.14, -0.42, 0), Angle(0, 102, -90), 1.019},
        fempos = {Vector(-0.65, -0.28, 0), Angle(0, 101.7, -90), 0.985},
        skin = 7,
        norender = true,
        placement = "face",
        name = "Nerd glasses(Full Black GTA V)"
    },

    ["cart_vietnam_helmet"] = {
        model = "models/vietnam_helmet/vietnam_helmet.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-0.11, -0.33, 0), Angle(0, 93.8, 90), 0.992},
        fempos = {Vector(-1.21, -0.51, 0), Angle(0, 94.8, 90), 1.013},
        skin = 0,
        placement = "head",
        norender = true,
        bonemerge = true,
        name = "Vietnam Helmet"
    },

    ["wrench_mask"] = {
        model = "models/models/wrenchmask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-1.34, -5.76, 0), Angle(180, 106.2, 90), 0.493},
        fempos = {Vector(-1.5, -5.81, 0), Angle(180, 108.6, 90), 0.47},
        skin = 0,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = true,
        name = "Wrench mask"
    },

    ["tornsmask"] = {
        model = "models/annetteanderson/mtmte/mask_tarn.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.02, -6.73, 0), Angle(180, 112.2, 90), 0.795},
        fempos = {Vector(-0.69, -6.32, 0), Angle(180, 110.8, 90), 0.73},
        skin = 0,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = true,
        name = "Tarn's mask"
    },

    ["megatronusmask"] = {
        model = "models/annetteanderson/tfone/megatronus mask.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.46, -4.73, 0), Angle(180, 106.8, 90), 0.696},
        fempos = {Vector(2.5, -5.05, 0), Angle(180, 102.6, 90), 0.58},
        skin = 0,
        placement = "face",
        fit = "mask",
        norender = true,
        bonemerge = true,
        name = "Megatronus mask"
    },

    ["seriousglasses"] = {
        model = "models/skibidiskibidiskibidi/shades.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.75, -3.23, 0), Angle(180, 92.4, 90), 0.988},
        fempos = {Vector(1.22, -3.12, 0), Angle(180, 96.8, 90), 1.012},
        skin = 0,
        placement = "face",
        norender = true,
        bonemerge = true,
        name = "Serious glasses"
    },

    ["gang_headband"] = {
        model = "models/adodhats/headband.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4.75, -0.98, 0), Angle(-0.96, -69.7, -90.96), 1.072},
        fempos = {Vector(3.93, -0.8, -0.35), Angle(-180, 109, 85.21), 1.181},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Black Paisley Headband"
    },

    ["2011x_cap"] = {
        model = "models/griggs/2011x_cap.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5, 0, 0), Angle(0, -75, -90), 1.12},
        fempos = {Vector(4, -0.1, 0), Angle(0, -75, -90), 1.125},
        skin = 0,
        norender = true,
        placement = "head",
        name = "X's Runaway Cap",
    },

    ["cap_colorable"] = {
        model = "models/griggs/cap_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5, 0.4, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3.5, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Baseball Cap",
    },

    ["fedora_colorable"] = {
        model = "models/griggs/fedora_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.5, -0.2, 0), Angle(90, -80, -90), 1},
        fempos = {Vector(4.5, -0.2, 0), Angle(90, -75, -90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Fedora",
    },

    ["fedora_line_colorable"] = {
        model = "models/griggs/fedora_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.5, -0.2, 0), Angle(90, -80, -90), 1},
        fempos = {Vector(4.5, -0.2, 0), Angle(90, -75, -90), 1},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Fedora (Line)",
    },

    ["fedora_black_line_colorable"] = {
        model = "models/griggs/fedora_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(5.5, -0.2, 0), Angle(90, -80, -90), 1},
        fempos = {Vector(4.5, -0.2, 0), Angle(90, -75, -90), 1},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Black Fedora (Line)",
    },

    ["hat01_colorable"] = {
        model = "models/griggs/hat01_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.8, 0.2, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Cap",
    },

    ["hat01_white_line_colorable"] = {
        model = "models/griggs/hat01_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.8, 0.2, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable White Cap (Line)",
    },

    ["hat01_black_line_colorable"] = {
        model = "models/griggs/hat01_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(3.8, 0.2, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Black Cap (Line)",
    },

    ["hat03_colorable"] = {
        model = "models/griggs/hat03_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4, 0, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3.8, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Beanie",
    },

    ["hat03_line_colorable"] = {
        model = "models/griggs/hat03_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4, 0, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3.8, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Striped Beanie",
    },

    ["hat03_double_line_colorable"] = {
        model = "models/griggs/hat03_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(4, 0, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(3.8, 0.2, 0), Angle(180, 105, 90), 1},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Double-Striped Beanie",
    },

    ["earmuffs_colorable"] = {
        model = "models/griggs/headphones_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.8, -1, 0), Angle(180, 105, 90), 1},
        fempos = {Vector(1.8, -1, 0), Angle(180, 105, 90), 0.95},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Earmuffs",
    },

    ["snowbeanie_colorable"] = {
        model = "models/griggs/snowbeanie_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.4, -0.7, 0), Angle(0, -80, -90), 1.05},
        fempos = {Vector(-0.5, -1, 0), Angle(0, -80, -90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Snowbeanie Colorable",
    },

    ["tophat_colorable"] = {
        model = "models/griggs/tophat_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2, 0.4, 0), Angle(0, -95, -90), 1},
        fempos = {Vector(1, 0.1, 0), Angle(0, -95, -90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Tophat",
    },

    ["tophat_white_line_colorable"] = {
        model = "models/griggs/tophat_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2, 0.4, 0), Angle(0, -95, -90), 1},
        fempos = {Vector(1, 0.1, 0), Angle(0, -95, -90), 1},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Tophat White (Line)",
    },

    ["tophat_black_line_colorable"] = {
        model = "models/griggs/tophat_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2, 0.4, 0), Angle(0, -95, -90), 1},
        fempos = {Vector(1, 0.1, 0), Angle(0, -95, -90), 1},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "head",
        name = "Colorable Tophat Black (Line)",
    },

    ["aviators_black_colorable"] = {
        model = "models/griggs/aviators_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.5, -0.8, 0), Angle(180, 100, 90), 0.95},
        fempos = {Vector(-0.2, -1, 0), Angle(180, 100, 90), 0.9},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Aviators Black Colorable",
    },

    ["aviators_white_colorable"] = {
        model = "models/griggs/aviators_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.5, -0.8, 0), Angle(180, 100, 90), 0.95},
        fempos = {Vector(-0.2, -1, 0), Angle(180, 100, 90), 0.9},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Aviators White Colorable",
    },

    ["aviators_whole_colorable"] = {
        model = "models/griggs/aviators_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.5, -0.8, 0), Angle(180, 100, 90), 0.95},
        fempos = {Vector(-0.2, -1, 0), Angle(180, 100, 90), 0.9},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Aviators Fully Colorable",
    },

    ["balaclava_hood_colorable"] = {
        model = "models/griggs/balaclava_hood_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.7, -5.5, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26, -5.4, 0), Angle(180, 100, 90), 0.95},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Balaclava with Hood Colorable",
    },

    ["bigglasses_black_colorable"] = {
        model = "models/griggs/big_glasses_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.5, -0.6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-0.2, -0.5, 0), Angle(180, 100, 90), 0.95},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Big Glasses Black Colorable",
    },

    ["bigglasses_white_colorable"] = {
        model = "models/griggs/big_glasses_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.5, -0.6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-0.2, -0.5, 0), Angle(180, 100, 90), 0.95},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Big Glasses White Colorable",
    },

    ["bigglasses_whole_colorable"] = {
        model = "models/griggs/big_glasses_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.5, -0.6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-0.2, -0.5, 0), Angle(180, 100, 90), 0.95},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Big Glasses Fully Colorable",
    },

    ["fancyglasses_colorable"] = {
        model = "models/griggs/fancyglasses_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.6, 0.2, 0), Angle(0, -90, -90), 1.1},
        fempos = {Vector(-0.5, 0.2, 0), Angle(0, -90, -90), 1.1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Colorable Cool Glasses",
    },

    ["fancyglasses_nt_colorable"] = {
        model = "models/griggs/fancyglasses_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(0.6, 0.2, 0), Angle(0, -90, -90), 1.1},
        fempos = {Vector(-0.5, 0.2, 0), Angle(0, -90, -90), 1.1},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "Colorable Cool Glasses (Not Transparent)",
    },

    ["ringmaster_default_colorable"] = {
        model = "models/griggs/ringster_mask_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        skin = 0,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "The RingMaster Mask (Default)",
    },

    ["ringmaster_reverse_colorable"] = {
        model = "models/griggs/ringster_mask_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        skin = 1,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "The RingMaster Mask (Reverse)",
    },

    ["ringmaster_whole_colorable"] = {
        model = "models/griggs/ringster_mask_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        skin = 2,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "The RingMaster Mask (Whole)",
    },

    ["el_mano_default_colorable"] = {
        model = "models/griggs/ringster_mask_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        skin = 3,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "The El Mano Mask (Default)",
    },

    ["el_mano_reverse_colorable"] = {
        model = "models/griggs/ringster_mask_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        skin = 4,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "The El Mano Mask (Reverse)",
    },

    ["el_mano_whole_colorable"] = {
        model = "models/griggs/ringster_mask_colorable.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        fempos = {Vector(-26.5, -6, 0), Angle(180, 100, 90), 1},
        skin = 5,
        bSetColor = true,
        norender = true,
        placement = "face",
        name = "The El Mano Mask (Whole)",
    },

    ["scarf_colorable"] = {
        model = "models/griggs/scarf01.mdl",
        bone = "ValveBiped.Bip01_Spine4",
        malepos = {Vector(-18, 8, 0), Angle(0, 75, 90), 1},
        fempos = {Vector(-18, 5.5, 0), Angle(0, 80, 90), 0.9},
        skin = 0,
        bSetColor = true,
        placement = "torso",
        name = "Colorable Scarf",
    },

    ["grace_cross"] = {
        model = "models/griggs/zcity_accessories/grace_cross.mdl",
        bone = "ValveBiped.Bip01_Spine2",
        malepos = {Vector(6, 6.1, 0), Angle(0, 90, 90), 1.2},
        fempos = {Vector(3, 5.4, 0), Angle(0, 80, 90), 1.1},
        skin = 0,
        placement = "torso",
        name = "Believer's Cross",
    },

    ["flowery_pin"] = {
        model = "models/griggs/zcity_accessories/jarona_pin.mdl",
        bone = "ValveBiped.Bip01_Spine2",
        malepos = {Vector(5, 7.3, -3.5), Angle(17, 90, 90), 0.8},
        fempos = {Vector(2, 6.4, -3), Angle(23, 90, 90), 0.8},
        skin = 0,
        placement = "torso",
        name = "Flowery's Pin",
    },

    ["soul_colorable"] = {
        model = "models/griggs/zcity_accessories/soul_colourable.mdl",
        bone = "ValveBiped.Bip01_Spine2",
        malepos = {Vector(6, 6.1, 0), Angle(0, 90, 90), 1.2},
        fempos = {Vector(3, 5.4, 0), Angle(0, 80, 90), 1.1},
        skin = 0,
        bSetColor = true,
        placement = "torso",
        name = "Human Soul",
    },
}

if file.Exists("models/panama.001/panama.001.mdl", "GAME") then
    hg.Accessories["panama_hat"] = {
        model = "models/panama.001/panama.001.mdl",
        bone = "ValveBiped.Bip01_Head1",
        malepos = {Vector(2.23, -2.87, 0.2), Angle(0, 125.43, 92.87), 1},
        fempos = {Vector(0.96, -3.51, -0.32), Angle(0, 113.94, 89.04), 1},
        skin = 0,
        norender = true,
        placement = "head",
        name = "Panama Hat"
    }
end

