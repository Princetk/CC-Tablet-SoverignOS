speaker = peripheral.find("speaker")

function speaker_shutdown()
    if not settings.playStopSound then
        return
    end
    speaker.playNote("bass",1,5)
    os.sleep(0.15)
    speaker.playNote("bass",1,3)
    os.sleep(0.15)
    speaker.playNote("bass",1,1)
end

function speaker_startup()
    if not settings.playStartSound then
        return
    end
    speaker.playNote("bell")
    os.sleep(0.15)
    speaker.playNote("bell",1,3)
    os.sleep(0.15)
    speaker.playNote("bell",1,5)
end


function speaker_alert()
    speaker.playNote("bell")
end

function speaker_success()
    speaker.playNote("chime",1,5)
end

function speaker_fail()
    speaker.playNote("pling")
end