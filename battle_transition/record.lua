--[[
    (mGBA) Records a sequence of screenshots for use in a battle_transition preview

    Before starting the script, interact with a trainer and talk until one more
    A press would start the battle. This script will perform that last A press.
    
    The series of images then can be turned into a gif using imagemagick's `convert`
    
    > convert -size 240x160 -delay 5 `seq -f "%.0f.png" -s " " 0 74` -loop 0 -layers OptimizeFrame preview.gif
]]

filenameTemplate = "build/screenshots/%d.png"
imageFrame = 0

GBA_KEY_A = 0

tb = console:createBuffer("Record")
function poll()
	local frame = emu:currentFrame()
	if (0 == frame % 3) then
		if (10 == imageFrame) then
			emu:addKey(GBA_KEY_A)
		end
		if (11 == imageFrame) then
			emu:clearKey(GBA_KEY_A)
		end
		
		if (74 == imageFrame) then
			callbacks:remove(cbidPoll)
		end
		
		local filename = string.format(filenameTemplate, imageFrame)
		tb:moveCursor(0,0)
		tb:print(filename)
		emu:screenshot(filename)
		
		imageFrame = imageFrame + 1
	end
end
cbidPoll = callbacks:add("frame", poll)
