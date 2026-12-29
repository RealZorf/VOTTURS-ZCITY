if SERVER then AddCSLuaFile() end
ENT.Base = "ent_hg_grenade_flashbang"
ENT.Spawnable = false
ENT.Model = "models/weapons/eqp/thrnw/w_arccw_r_clbr_zarya.mdl"
ENT.timeToBoom = 4
ENT.SoundMain = "grenades/grenade_flash_start_indoor_distant.wav"
ENT.SoundFar = "grenades/grenade_flash_start_outdoor_distant.wav"
ENT.SoundBass = {
	"snd_jack_fireworksplodeclose.wav",
	"snd_jack_fireworksplodefar.wav"
}
