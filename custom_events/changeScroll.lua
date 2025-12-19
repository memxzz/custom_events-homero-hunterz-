 local downscrollActive = false

 function onEvent(name,value1,value2)
    if name ~= "changeScroll" then return end
    local isDown = value1 ~= "0"
    downscrollActive = isDown
    -- Mover flechas del jugador y oponente
    for i = 0, 3 do
       setPropertyFromGroup('playerStrums', i, 'y', 50)  -- nueva posición arriba
    end

    debugPrint(isDown and "downscroll" or "upscroll")
 end
function onSpawnNote(note)
    debugPrint(note)
    if downscrollActive then
        setPropertyFromGroup('notes', note, 'y', 50) -- Aparece desde abajo
    else
        setPropertyFromGroup('notes', note, 'y', 570) -- Aparece desde arriba
    end
end
