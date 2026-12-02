-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MusicManager

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (<- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "playerStateUtil" (<- JR.callStatic "PlayerStateUtil" "getInstance_0" #[])
    JR.setField this "timeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 0)])
    JR.setField this "playerListener" (<- JR.newWith "MusicManager_MusicManagerPlayerListener" this #[] #[this])
    JR.setField this "PLAY" (JV.str "Play ")
    JR.setField this "SONG" (JV.str " for: ")
    JR.setField this "NEXT_SONG" (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "NEXT") (JV.str " Song: "))
    JR.setField this "STOPPING" (JV.str "Stopping Current Song: ")
    JR.setField this "ENDING" (JV.str "Ending Current Song: ")
    JR.setField this "WAITING_FOR_MEDIA_TO_END" (JV.str "Waiting for media to end")
    JR.setField this "ALREADY_PLAYING" (JV.str "Already Playing: ")
    JR.setField this "ALREADY_ENDED" (JV.str "Last Song already ended: ")
    JR.setField this "currentSongSound" (<- JR.callStatic "NoSound" "getInstance_0" #[])
    JR.setField this "nextSongSound" (<- JR.callStatic "NoSound" "getInstance_0" #[])
    JR.setField this "stopped" (JV.bool true)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_startNewSong_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "nextSongSound") (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
        let mut l_randomSongSound : JV := (<- JR.call (<- JR.getField this "basicArrayListUtil") "getRandom_1" #[(<- JR.getField this "songList")])
        let _ := (<- JR.call this "nextSong_3" #[l_randomSongSound, (JV.int 0), (JV.int 0)])
        pure ()
    let _ := (<- JR.call this "process_0" #[])
    pure JV.null


def m_nextSong_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextSongSound : JV := (JR.arg jargs 0)
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "NEXT_SONG")]) "append_1" #[(<- JR.call l_nextSongSound "getResource_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
    JR.setField this "nextSongSound" l_nextSongSound
    let _ := (<- JR.call this "reset_0" #[])
    JR.setField this "stopped" (JV.bool false)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "reset" (JV.bool true)
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.getField this "stopped") then
            return JV.null
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "songList") "size_0" #[]) (JV.int 0)) then
            return JV.null
        if JR.truth (<- JR.cor ((<- JR.cand (<- JR.call (<- JR.getField this "timeDelayHelper") "isTime_1" #[(<- JR.getField (<- JR.getField this "gameTickTimeDelayHelper") "startTime")]) (do pure (JR.not (<- JR.getField this "noDuration"))))) (do pure (<- JR.getField this "reset"))) then
            JR.setField this "reset" (JV.bool false)
            JR.setField this "noDuration" (JV.bool false)
            let mut l_endingCurrentSongSound : JV := (<- JR.getField this "currentSongSound")
            let mut l_nextSongSound : JV := (<- JR.getField this "nextSongSound")
            JR.setField this "nextSongSound" (<- JR.callStatic "NoSound" "getInstance_0" #[])
            if JR.truth (<- JR.eq l_nextSongSound (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
                JR.setField this "currentSongSound" (<- JR.call (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[]) "getRandom_1" #[(<- JR.getField this "songList")])
                pure ()
            else
                JR.setField this "currentSongSound" l_nextSongSound
                pure ()
            let mut l_startingCurrentSongSound : JV := (<- JR.getField this "currentSongSound")
            let mut l_duration : JV := (JR.asJ (JR.toJ (<- JR.call (<- JR.getField this "currentSongSound") "getDuration_0" #[])))
            JR.setField (<- JR.getField this "timeDelayHelper") "delay" (JR.asI (JR.toI l_duration))
            if JR.truth (<- JR.le l_duration (JV.long 0)) then
                let mut l_NO_DURATION_FOR : JV := (JV.str "No Duration for: ")
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[l_NO_DURATION_FOR]) "append_1" #[(<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
                let _ := (<- JR.call (<- JR.call (<- JR.getField this "currentSongSound") "getPlayerP_0" #[]) "addPlayerListener_1" #[(<- JR.getField this "playerListener")])
                JR.setField this "noDuration" (JV.bool true)
                pure ()
            if JR.truth (<- JR.ne l_endingCurrentSongSound (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
                if JR.truth (<- JR.cand (<- JR.eq l_endingCurrentSongSound l_startingCurrentSongSound) (do pure (<- JR.eq (<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "getState_0" #[]) (<- JR.getStatic "Player" "STARTED")))) then
                    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "ALREADY_PLAYING")]) "append_1" #[(<- JR.call l_endingCurrentSongSound "getResource_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
                    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "STOPPING")]) "append_1" #[(<- JR.call l_endingCurrentSongSound "getResource_0" #[])]) "append_1" #[(<- JR.getField this "SONG")]) "appendlong_1" #[l_duration]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
                    let _ := (<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "stop_0" #[])
                    let _ := (<- JR.call this "waitForStateChange_2" #[l_endingCurrentSongSound, l_startingCurrentSongSound])
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "getState_0" #[]) (<- JR.getStatic "Player" "STARTED")) then
                        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "STOPPING")]) "append_1" #[(<- JR.call l_endingCurrentSongSound "getResource_0" #[])]) "append_1" #[(<- JR.getField this "SONG")]) "appendlong_1" #[l_duration]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
                        let _ := (<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "stop_0" #[])
                        let _ := (<- JR.call this "waitForStateChange_2" #[l_endingCurrentSongSound, l_startingCurrentSongSound])
                        pure ()
                    else
                        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "ALREADY_ENDED")]) "append_1" #[(<- JR.getField this "PLAY")]) "append_1" #[(<- JR.call l_startingCurrentSongSound "getResource_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
                        if JR.truth (<- JR.callStatic "AvianUtil" "isAvian_0" #[]) then
                            let _ := (<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "stop_0" #[])
                            let _ := (<- JR.call (<- JR.call l_startingCurrentSongSound "getPlayerP_0" #[]) "stop_0" #[])
                            pure ()
                        let _ := (<- JR.call (<- JR.call l_startingCurrentSongSound "getPlayerP_0" #[]) "start_0" #[])
                        pure ()
                    pure ()
                pure ()
            else
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "PLAY")]) "append_1" #[(<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])]) "append_1" #[(<- JR.getField this "SONG")]) "appendlong_1" #[l_duration]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
                let _ := (<- JR.call (<- JR.call (<- JR.getField this "currentSongSound") "getPlayerP_0" #[]) "start_0" #[])
                pure ()
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_resource : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
            if JR.truth (<- JR.ne (<- JR.getField this "currentSongSound") (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
                l_resource := (<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])
                pure ()
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION_LABEL") l_resource), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_waitForStateChange_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_endingCurrentSongSound : JV := (JR.arg jargs 0)
    let mut l_startingCurrentSongSound : JV := (JR.arg jargs 1)
    repeat
        if !(JR.truth (<- JR.eq (<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "getState_0" #[]) (<- JR.getStatic "Player" "STARTED"))) then break
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.getField this "WAITING_FOR_MEDIA_TO_END"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 100)])
        pure ()
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call (<- JR.getField this "playerStateUtil") "convert_1" #[(<- JR.call (<- JR.call l_endingCurrentSongSound "getPlayerP_0" #[]) "getState_0" #[])])]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]) "append_1" #[(<- JR.getField this "PLAY")]) "append_1" #[(<- JR.call l_startingCurrentSongSound "getResource_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
    let _ := (<- JR.call (<- JR.call l_startingCurrentSongSound "getPlayerP_0" #[]) "start_0" #[])
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_currentSongSound : JV := (<- JR.getField this "currentSongSound")
        if JR.truth (<- JR.ne l_currentSongSound (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
            JR.setField this "stopped" (JV.bool true)
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "ENDING")]) "append_1" #[(<- JR.call l_currentSongSound "getResource_0" #[])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
            let _ := (<- JR.call (<- JR.call l_currentSongSound "getPlayerP_0" #[]) "stop_0" #[])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "timeDelayHelper") "setStartTime_1" #[(JV.int 0)])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.getField this "commonStrings") "END")]) "append_1" #[(<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "toString_1" #[l_currentSongSound])]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "END")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_resource : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
            if JR.truth (<- JR.ne (<- JR.getField this "currentSongSound") (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
                l_resource := (<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])
                pure ()
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION_LABEL") l_resource), this, (<- JR.getField (<- JR.getField this "commonStrings") "END"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_musicServiceClass : JV := (JR.arg jargs 0)
    let mut l_songList : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "songList" l_songList
    pure this

initialize JR.registerClass {
    name := "MusicManager",
    javaName := "org.allbinary.media.audio.music.MusicManager",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("commonSeps", JV.null), ("basicArrayListUtil", JV.null), ("gameTickTimeDelayHelper", JV.null), ("playerStateUtil", JV.null), ("timeDelayHelper", JV.null), ("playerListener", JV.null), ("PLAY", JV.null), ("SONG", JV.null), ("NEXT_SONG", JV.null), ("STOPPING", JV.null), ("ENDING", JV.null), ("WAITING_FOR_MEDIA_TO_END", JV.null), ("ALREADY_PLAYING", JV.null), ("ALREADY_ENDED", JV.null), ("songList", JV.null), ("currentSongSound", JV.null), ("nextSongSound", JV.null), ("reset", (JV.bool false)), ("noDuration", (JV.bool false)), ("stopped", (JV.bool false))],
    statics := #[],
    methods := #[
        ("startNewSong_0", #[], false, m_startNewSong_0), 
        ("nextSong_3", #["Sound", "int", "int"], false, m_nextSong_3), 
        ("reset_0", #[], false, m_reset_0), 
        ("process_0", #[], false, m_process_0), 
        ("waitForStateChange_2", #["Sound", "Sound"], false, m_waitForStateChange_2), 
        ("stop_0", #[], false, m_stop_0), 
        ("jinit_2", #["Class", "BasicArrayList"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MusicManager


namespace jclass_MusicManager_MusicManagerPlayerListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_playerUpdate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_player : JV := (JR.arg jargs 0)
    let mut l_event : JV := (JR.arg jargs 1)
    let mut l_eventData : JV := (JR.arg jargs 2)
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[l_event, this, (<- JR.getField (<- JR.getField (<- JR.getField this "musicManager") "commonStrings") "PROCESS")])
    if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq l_event (<- JR.getStatic "PlayerListener" "END_OF_MEDIA")) (do pure (<- JR.eq l_event (<- JR.getStatic "PlayerListener" "STOPPED")))) (do pure (<- JR.eq l_event (<- JR.getStatic "PlayerListener" "CLOSED")))) then
        let _ := (<- JR.call (<- JR.getField this "musicManager") "reset_0" #[])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_musicManager : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "musicManager" l_musicManager
    pure this

initialize JR.registerClass {
    name := "MusicManager_MusicManagerPlayerListener",
    javaName := "org.allbinary.media.audio.music.MusicManager$MusicManagerPlayerListener",
    super := "Object",
    interfaces := #["PlayerListener"],
    isInterface := false,
    fields := #[("jouter", JV.null), ("musicManager", JV.null)],
    statics := #[],
    methods := #[
        ("playerUpdate_3", #["Player", "String", "Any"], false, m_playerUpdate_3), 
        ("jinit_1", #["MusicManager"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MusicManager_MusicManagerPlayerListener


