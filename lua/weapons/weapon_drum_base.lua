SWEP.Base = "homigrad_base"
SWEP.PrintName = "Drum Weapon Base"
SWEP.Spawnable = false

function SWEP:PostFireBullet(bullet)
	SlipWeapon(self, bullet)
end

function SWEP:ReloadStartPost()
	if IsValid(self:GetOwner()) then hook.Run("HGReloading", self) end
end

function SWEP:InitializePost()
	self.Drum = {}

	for i = 1, self.Primary.ClipSize do
		self.Drum[i] = 1
	end
end

function SWEP:SendDrum()
	if SERVER then self:SetNWString("drum", table.concat(self.Drum, " ")) end
end

function SWEP:ShiftDrum(val)
	val = math.max(math.Round(val % #self.Drum), 1)

	for i = 1, val do
		table.insert(self.Drum, table.remove(self.Drum, 1))
	end

	self:SetNWInt("drumroll", self:GetNWInt("drumroll", 0) + val)
	self:SetNWString("drum", table.concat(self.Drum, " "))
end

function SWEP:GetDrum()
	if (self.DrumLastPredicted or 0) < CurTime() then
		local drum = string.Split(self:GetNWString("drum"), " ")

		for i = 1, #self.Drum do
			self.Drum[i] = tonumber(drum[i]) or 1
		end
	end

	return self.Drum
end

function SWEP:SetDrum(drum)
	self.Drum = drum
	self.DrumLastPredicted = CurTime() + 1
end

function SWEP:Unload()
	if CLIENT then return end

	for i = 1, #self.Drum do
		self.Drum[i] = 0
	end

	self:SendDrum()
end

function SWEP:InsertAmmo()
	local owner = self:GetOwner()
	if not owner.GetAmmoCount then self:SetClip1(self:GetMaxClip1()) return end

	local ammo = self:GetPrimaryAmmoType()

	if SERVER then
		owner:GiveAmmo(self:Clip1(), ammo, true)
		self:SetClip1(0)
	end

	local count = owner:GetAmmoCount(ammo)
	local need = math.min(count, self:GetMaxClip1())
	self:SetClip1(need)

	for i = 1, #self.Drum do
		self.Drum[i] = i <= need and 1 or 0
	end

	self:SendDrum()
	owner:SetAmmo(count - need, ammo)
end

local phrases = {
	"Didn't fire...",
	"Lucky me...",
	"I thought that was it...",
	"Still not dead...",
	"I knew it wasn't there! I really did!",
	"FUCK- Thought it would fire...",
	"HELL YEAH!",
	"Luck is on my side!",
}

function SWEP:Shoot(override)

	if not self:CanPrimaryAttack() then return false end
	if self:KeyDown(IN_USE) and !IsValid(self:GetOwner().FakeRagdoll) then return false end
	if not self:CanUse() then return false end
	if CLIENT and self:GetOwner() != LocalPlayer() and not override then return false end
	local primary = self.Primary

	if primary.Next > CurTime() then return false end
	if (primary.NextFire or 0) > CurTime() then return false end

	self.Drum = SERVER and self.Drum or CLIENT and self:GetDrum()

	if self.Drum[1] != 1 then
		self.LastPrimaryDryFire = CurTime()
		self:PrimaryShootEmpty()
		primary.Automatic = false
		self:ShiftDrum(1)
		self.shooanim = 1

		local ply = self:GetOwner()
		if SERVER and IsValid(ply) and ply:IsPlayer() and ply.organism and self.Rolled and self:Clip1() > 0 and ply.suiciding then
			ply.organism.adrenalineAdd = ply.organism.adrenalineAdd + self:Clip1()
			ply.organism.fearadd = ply.organism.fearadd + 0.5
			ply:Notify(phrases[math.random(#phrases)], 1, "suicide", nil, nil, Color(122, 0, 0))
			hg.achievements.AddPlayerAchievement(ply, "deadlygambling", 1)
		end

		return false
	end

	self.Drum[1] = -1
	self:ShiftDrum(1)

	primary.Next = CurTime() + primary.Wait
	self:SetLastShootTime(CurTime())
	primary.Automatic = weapons.Get(self:GetClass()).Primary.Automatic
	self:PrimaryShoot()
	self:PrimaryShootPost()
end
