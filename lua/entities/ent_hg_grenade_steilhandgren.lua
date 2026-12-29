if SERVER then AddCSLuaFile() end
ENT.Base = "ent_hg_grenade"
ENT.PrintName = "Grenade"
ENT.Model = "models/weapons/comradebear/ww2/w_stielhandgranate24.mdl"
ENT.timeToBoom = 5.3
ENT.Fragmentation = 15
ENT.BlastDis = 9.5
ENT.Penetration = 5
ENT.Sound = {"snd_jack_c4splodeclose.wav", "snd_jack_faesplodeclose.wav"}
ENT.SoundFar = {"mortar_strike_far_dist_03.wav"}
ENT.SoundBass = {
	"snd_jack_fragsplodeclose.wav",
	"snd_jack_bigsplodeclose.wav"
}
