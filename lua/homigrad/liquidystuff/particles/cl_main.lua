local fps = 1 / 24
local delay = 0
local CurTime = CurTime
gasparticles_hook = gasparticles_hook or {}
local gasparticles_hook = gasparticles_hook
hook.Add("PostDrawOpaqueRenderables", "gasparticles", function(depth, _, sky3d)
	if depth or sky3d or #gasparticles == 0 then return end

	local time = CurTime()
	if delay <= time then
		delay = time + fps
		gasparticles_hook[2](fps)
	end

	gasparticles_hook[1]((delay - time) / fps)
end)