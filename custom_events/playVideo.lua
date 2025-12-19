local allowCountdown = false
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
function float_to_bool(f)
    return f ~= 0.0
end
function onEvent(name,value1,value2)
   local variables = mysplit(value2,",")
   local canSkip = float_to_bool(variables[1])
   local forMidSong = float_to_bool(variables[2])
   debugPrint("why")

   startVideo(tostring(value1),canSkip,forMidSong,false,false)
end
