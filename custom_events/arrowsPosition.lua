local time = 0
function mysplit (inputstr, sep)
   -- if sep is null, set it as space
   if sep == nil then
      sep = '%s'
   end
   -- define an array
   local t={}
   -- split string based on sep
   for str in string.gmatch(inputstr, '([^'..sep..']+)')
   do
      -- insert the substring in table
      table.insert(t, str)
   end
   -- return the array
   return t
end
function convertNumber(value1,value2)
   local newvalue = tonumber(value1)-1
   if tonumber(value2) == 0 then
      local val = tonumber(value1)
      newvalue = 3 + val

   end
   return newvalue
end
function offsetYDetermic()
   local downscrollY = 570
   --debugPrint("downscroll: "..tostring(downscroll))
   if not downscroll then
       downscrollY = 50
       --debugPrint("why would you do that.")
   end
   return downscrollY
end
function moveArrows(arrows,duration,givenPosition,mode,ogValues1,target,easeMode)

   for i,arrow in pairs(arrows) do
       local pos = givenPosition
       if mode == "offset" then
           local opponentOffset = 640
           if target == 0 then
                opponentOffset = 0
           end
           pos = {
              ["x"] = (pos.x + (620 + ogValues1[i]*110))-opponentOffset,
              ["y"] = pos.y
           }
       else
           pos = {
              ["x"] = pos.x+620,
              ["y"] = pos.y
           }
       end
       local adaptedY = (pos.y * -1)+offsetYDetermic()
       if downscroll then adaptedY = pos.y + 570 debugPrint("huh") end
       --debugPrint(tostring(adaptedY)..", "..tostring(pos.y))
       noteTweenX(
           tostring(target).."moveArrowX"..tostring(ogValues1[i]),
           arrow,
           pos.x,
           duration,
           easeMode
        )
        noteTweenY(
           tostring(target).."moveArrowY"..tostring(ogValues1[i]),
           arrow,
           adaptedY,
           duration,
           easeMode
        )
       --debugPrint(tostring(target).."moveArrowX"..tostring(ogValues1[i])..", "..tostring(target).."moveArrowY"..tostring(ogValues1[i]))
   end
end
function onEvent(name,value1,value2)
    --local numbers = split(value1,",")
    local value1Values = mysplit(value1,",")
    local value2Values = mysplit(value2,",")
    local notesAffected = {}
    local mode = value2Values[5]
    local easeMode = value2Values[6]
    local notesTarget   = tonumber(value2Values[1])
    local arrowsPos = {
        ["x"] = tonumber(value2Values[2]),
        ["y"] = tonumber(value2Values[3])
    }
    local tweenDuration = tonumber(value2Values[4])
    for i,v in pairs(value1Values) do
        local nv = convertNumber(v,notesTarget)
        notesAffected[i] = nv
    end
    --debugPrint(mode)
    --debugPrint(getProperty("notes"))
    moveArrows(notesAffected,tweenDuration,arrowsPos,mode,value1Values,notesTarget,easeMode)
end
function onUpdate(dt)
    time = time + dt
end
