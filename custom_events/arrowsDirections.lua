local time = 0
local doing = false
local oppositeToDefaultOrientation = false
function ntdFIX()
    if not doing then
        doing = true
        addHaxeLibrary('FlxRect', 'flixel.math')
    end

    for i = 0, getProperty('notes.length')-1 do
        local noteData = getPropertyFromGroup('notes', i, 'noteData')
        setPropertyFromGroup('notes', i, 'clipRect', nil)

        if getPropertyFromGroup('notes', i, 'isSustainNote') then
            local strumGroup = getPropertyFromGroup('notes', i, 'mustPress') and 'playerStrums' or 'opponentStrums'
            setPropertyFromGroup('notes', i, 'angle', getPropertyFromGroup(strumGroup, noteData, 'direction') - 90)
        else
            local strumGroup = (noteData >= 4) and 'playerStrums' or 'opponentStrums'
            setPropertyFromGroup('notes', i, 'angle', getPropertyFromGroup(strumGroup, noteData, 'angle'))
        end
    end
   --if true then return end
  -- debugPrint("SATAN!!!")
    --makeLuaText("debugplz",oppositeToDefaultOrientation)
  --addLuaText("debugplz")
  --if not oppositeToDefaultOrientation then return end
-- Lua: pasamos la variable downscroll a Haxe
  -- if not oppositeToDefaultOrientation then return end
 if downscroll or oppositeToDefaultOrientation and not downscroll  then
				runHaxeCode([[
					game.notes.forEachAlive(function(daNote) {

						if(daNote.distance > 0 && daNote.wasGoodHit)
						{
							strumGroup = game.playerStrums;
							if(!daNote.mustPress) strumGroup = game.opponentStrums;
							strumY = strumGroup.members[daNote.noteData].y - (daNote.swagWidth / 2);
							swagRect = new FlxRect(0, 0, daNote.frameWidth, daNote.frameHeight);
							swagRect.height = (50 + (-daNote.distance)) / daNote.scale.y;
							swagRect.y = daNote.frameHeight - swagRect.height;

							daNote.clipRect = swagRect;
							//trace(swagRect);
						}
					});
				]])
      end
		if not downscroll or downscroll and oppositeToDefaultOrientation then
				runHaxeCode([[
					game.notes.forEachAlive(function(daNote) {

						if(daNote.distance < 0 && daNote.wasGoodHit)
						{
							strumGroup = game.playerStrums;
							if(!daNote.mustPress) strumGroup = game.opponentStrums;
							strumY = strumGroup.members[daNote.noteData].y + (daNote.swagWidth / 2);
							swagRect = new FlxRect(0, 0, daNote.width / daNote.scale.x, daNote.height / daNote.scale.y);
							swagRect.y = (50 - daNote.distance) / daNote.scale.y;
							swagRect.height -= swagRect.y;

							daNote.clipRect = swagRect;
							//trace(swagRect);
						}
					});
				]])
   end
end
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
function turnArrows(arrows,duration,angle,changeScrollDirection,target,easeMode)
   --debugPrint("angle: "..tostring(angle)..tostring(getSongPosition()))
   for i,arrow in pairs(arrows) do
        if changeScrollDirection ~= 2 then
           noteTweenAngle(
              tostring(target).."turnArrowAngle"..tostring(arrow),
              arrow,
              angle,
              duration,
              easeMode
           )
        end
        oppositeToDefaultOrientation = false
        --debugPrint(angle)
        if angle >= 180 or angle <= -180 then oppositeToDefaultOrientation = true end
        if changeScrollDirection == 1 or changeScrollDirection == 2 then
            noteTweenDirection(
               tostring(target).."turnArrowDirection"..tostring(arrow),
                arrow,
                angle+90,
                duration,
                easeMode
            )


        end

   end
end
function onEvent(name,value1,value2)
    --local numbers = split(value1,",")

    --debugPrint("name: "..tostring(name))
    if name ~= "arrowsDirections" then return end
    local value1Values = mysplit(value1,",")
    local value2Values = mysplit(value2,",")
    local notesAffected = {}

    local notesTarget   = tonumber(value2Values[1])
    local arrowsAngle   = tonumber(value2Values[2])
    local tweenDuration = tonumber(value2Values[3])
    local changeScrollDirection = tonumber(value2Values[4])
    local easeMode = value2Values[5]
    for i,v in pairs(value1Values) do
        local nv = convertNumber(v,notesTarget)
        notesAffected[i] = nv
    end
    --debugPrint(arrowsAngle)
    turnArrows(notesAffected,tweenDuration,arrowsAngle,changeScrollDirection,notesTarget,easeMode)
end
function onUpdatePost()
    ntdFIX()
end
