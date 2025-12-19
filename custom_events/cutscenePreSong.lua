local videoPlayed = false
local videoToPlay = "intro"
function onStartCountdown()
    if not videoPlayed then
        videoPlayed = true
        startVideo(songName.."_intro")
        return Function_Stop
    end
    return Function_Continue
end
function onVideoFinished()
    -- LIMPIA EL ESTADO DE CUTSCENE
    setProperty('inCutscene', false)

    -- Fuerza el inicio del countdown
    startCountdown()
end
