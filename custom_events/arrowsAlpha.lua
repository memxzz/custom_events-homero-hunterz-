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

function setArrowsAlpha(arrows, time,ease,value,ogValue,target)
    for i,arrow in pairs(arrows) do
        local arrowt = arrows[i]
        local tag = tostring(target).."arrowAlpha"..tostring(ogValue[i])
        local timet = time
        if time < 0.1 then timet = 0.1 end
        noteTweenAlpha(
         tag,
         arrowt,
         value,
         timet,
         ease)
         --debugPrint("arrow: "..tostring(arrowt)..", tag: "..tag)
         --debugPrint(tostring(target).."arrowAlpha"..tostring(ogValue[arrow])..": "..tostring(value))
    end
end
function onEvent(name,value1,value2)
    --local numbers = split(value1,",")
    if name ~= "arrowsAlpha" then return end
    local value1Values = mysplit(value1,",")
    local value2Values = mysplit(value2,",")
    local notesAffected = {}

    local notesTarget   = tonumber(value2Values[1])
    local valueToSet = tonumber(value2Values[2])
    local tweenDuration = tonumber(value2Values[3])
    local easeMode = value2Values[4]

    for i,v in pairs(value1Values) do
        local nv = convertNumber(v,notesTarget)
        notesAffected[i] = nv
    end
    setArrowsAlpha(notesAffected,tweenDuration,easeMode,valueToSet,value1Values,notesTarget)
end
function onUpdate(dt)
    time = time + dt
end
