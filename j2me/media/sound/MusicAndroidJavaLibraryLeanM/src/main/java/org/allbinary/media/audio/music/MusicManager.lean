-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MusicManager

def jfields (this : JV) : JM JV := do
    JR.setField this "PLAY" (JV.str "Play ")
    JR.setField this "FOR" (JV.str " for: ")
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "musicStrings" (<- JR.callStatic "MusicStrings" "getInstance_0" #[])
    JR.setField this "commonStateStrings" (<- JR.callStatic "CommonStateStrings" "getInstance_0" #[])
    JR.setField this "basicArrayListUtil" (<- JR.callStatic "BasicArrayListUtil" "getInstance_0" #[])
    JR.setField this "resourceUtil" (<- JR.callStatic "ResourceUtil" "getInstance_0" #[])
    JR.setField this "androidServicesUtil" (<- JR.callStatic "AndroidServicesUtil" "getInstance_0" #[])
    JR.setField this "gameTickTimeDelayHelper" (<- JR.callStatic "GameTickTimeDelayHelperFactory" "getInstance_0" #[])
    JR.setField this "timeDelayHelper" (<- JR.new "TimeDelayHelper" #[(JV.int 0)])
    JR.setField this "timeDelayHelper2" (<- JR.new "TimeDelayHelper" #[(JV.int 1200)])
    JR.setField this "currentSongSound" (<- JR.callStatic "NoSound" "getInstance_0" #[])
    JR.setField this "nextSongSound" (<- JR.callStatic "NoSound" "getInstance_0" #[])
    JR.setField this "leftVolume" (JR.asI (JV.int 100))
    JR.setField this "rightVolume" (JR.asI (JV.int 100))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_nextSong_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nextSongSound : JV := (JR.arg jargs 0)
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (<- JR.eq l_nextSongSound JV.null) then
        l_nextSongSound := (<- JR.callStatic "NoSound" "getInstance_0" #[])
        pure ()
    JR.setField this "nextSongSound" l_nextSongSound
    JR.setField this "leftVolume" (JR.asI l_leftVolume)
    JR.setField this "rightVolume" (JR.asI l_rightVolume)
    let _ := (<- JR.call this "reset_0" #[])
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField (<- JR.getField this "timeDelayHelper") "delay" (JR.asI (JV.int 0))
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "songList") "size_0" #[]) (JV.int 0)) then
        return JV.null
    if JR.truth (<- JR.call (<- JR.getField this "timeDelayHelper") "isTime_1" #[(<- JR.getField (<- JR.getField this "gameTickTimeDelayHelper") "startTime")]) then
        let _ := (<- JR.call this "startNewSong_0" #[])
        return JV.null
    if JR.truth (<- JR.call (<- JR.getField this "timeDelayHelper2") "isTime_1" #[(<- JR.getField (<- JR.getField this "gameTickTimeDelayHelper") "startTime")]) then
        if JR.truth (<- JR.call (<- JR.getField this "androidServicesUtil") "isServiceRunning_1" #[(<- JR.call (<- JR.getField this "musicServiceClass") "getName_0" #[])]) then
            pure ()
        else
            let _ := (<- JR.call this "startNewSong_0" #[])
            pure ()
        pure ()
    pure JV.null


def m_show_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index : JV := (JR.asI (<- JR.call (<- JR.getField this "songList") "size_0" #[]))
        repeat
            let jtemp6 : JV := (JR.dec l_index)
            l_index := jtemp6
            
            if !(JR.truth (<- JR.ge jtemp6 (JV.int 0))) then break
            let mut l_sound : JV := (<- JR.call (<- JR.getField this "songList") "get_1" #[l_index])
            let mut l_duration : JV := (JR.asJ (JR.toJ (<- JR.call l_sound "getDuration_0" #[])))
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "PLAY")]) "append_1" #[(<- JR.call l_sound "getResource_0" #[])]) "append_1" #[(<- JR.getField this "FOR")]) "appendlong_1" #[l_duration]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
            pure ()
        pure ()
    pure JV.null


def m_startNewSong_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "resourceUtil") "getContext_0" #[]) "stopService_1" #[(<- JR.getField this "currentIntent")])
        if JR.truth (<- JR.eq (<- JR.getField this "nextSongSound") (<- JR.callStatic "NoSound" "getInstance_0" #[])) then
            JR.setField this "currentSongSound" (<- JR.call (<- JR.getField this "basicArrayListUtil") "getRandom_1" #[(<- JR.getField this "songList")])
            pure ()
        else
            JR.setField this "currentSongSound" (<- JR.getField this "nextSongSound")
            JR.setField this "nextSongSound" (<- JR.callStatic "NoSound" "getInstance_0" #[])
            pure ()
        let mut l_duration : JV := (JR.asJ (JR.toJ (<- JR.call (<- JR.getField this "currentSongSound") "getDuration_0" #[])))
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "PLAY")]) "append_1" #[(<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])]) "append_1" #[(<- JR.getField this "FOR")]) "appendlong_1" #[l_duration]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
        JR.setField (<- JR.getField this "timeDelayHelper") "delay" (JR.asI (JR.toI l_duration))
        let _ := (<- JR.call (<- JR.getField this "currentIntent") "putExtra_2" #[(<- JR.getField (<- JR.getField this "musicStrings") "SONG_EXTRA"), (<- JR.call (<- JR.call (<- JR.getField this "resourceUtil") "getResourceId_1" #[(<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])]) "intValue_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "currentIntent") "putExtra_2" #[(<- JR.getField (<- JR.getField this "musicStrings") "LEFT_VOLUME"), (<- JR.getField this "leftVolume")])
        let _ := (<- JR.call (<- JR.getField this "currentIntent") "putExtra_2" #[(<- JR.getField (<- JR.getField this "musicStrings") "RIGHT_VOLUME"), (<- JR.getField this "rightVolume")])
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "resourceUtil") "getContext_0" #[]) "startService_1" #[(<- JR.getField this "currentIntent")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_resource : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
            if JR.truth (<- JR.ne (<- JR.getField this "currentSongSound") JV.null) then
                l_resource := (<- JR.call (<- JR.getField this "currentSongSound") "getResource_0" #[])
                pure ()
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION_LABEL") l_resource), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call (<- JR.getField this "resourceUtil") "getContext_0" #[]) "stopService_1" #[(<- JR.getField this "currentIntent")])
    pure JV.null


def m_pause_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_musicServiceClass : JV := (JR.arg jargs 1)
    let mut l_commonStateStrings : JV := (<- JR.callStatic "CommonStateStrings" "getInstance_0" #[])
    let mut l_musicPauseIntent : JV := (<- JR.new "Intent" #[l_activity, l_musicServiceClass])
    let _ := (<- JR.call l_musicPauseIntent "putExtra_2" #[(<- JR.getField l_commonStateStrings "ON_START_COMMAND"), (JV.int 1)])
    let _ := (<- JR.call l_activity "startService_1" #[l_musicPauseIntent])
    pure JV.null


def m_resume_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_musicServiceClass : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.call (<- JR.callStatic "AndroidServicesUtil" "getInstance_0" #[]) "isServiceRunning_1" #[(<- JR.call l_musicServiceClass "getName_0" #[])]) then
        let mut l_commonStateStrings : JV := (<- JR.callStatic "CommonStateStrings" "getInstance_0" #[])
        let mut l_musicResumeIntent : JV := (<- JR.new "Intent" #[l_activity, l_musicServiceClass])
        let _ := (<- JR.call l_musicResumeIntent "putExtra_2" #[(<- JR.getField l_commonStateStrings "ON_START_COMMAND"), (JV.int 2)])
        let _ := (<- JR.call l_activity "startService_1" #[l_musicResumeIntent])
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_musicServiceClass : JV := (JR.arg jargs 0)
    let mut l_songList : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (<- JR.getField (<- JR.getField this "commonStateStrings") "CONTEXT") (<- JR.call (<- JR.getField this "resourceUtil") "getContext_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    JR.setField this "musicServiceClass" l_musicServiceClass
    JR.setField this "currentIntent" (<- JR.new "Intent" #[(<- JR.call (<- JR.getField this "resourceUtil") "getContext_0" #[]), l_musicServiceClass])
    JR.setField this "songList" l_songList
    pure this

initialize JR.registerClass {
    name := "MusicManager",
    javaName := "org.allbinary.media.audio.music.MusicManager",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PLAY", JV.null), ("FOR", JV.null), ("commonStrings", JV.null), ("musicStrings", JV.null), ("commonStateStrings", JV.null), ("basicArrayListUtil", JV.null), ("resourceUtil", JV.null), ("androidServicesUtil", JV.null), ("gameTickTimeDelayHelper", JV.null), ("timeDelayHelper", JV.null), ("timeDelayHelper2", JV.null), ("songList", JV.null), ("currentSongSound", JV.null), ("nextSongSound", JV.null), ("leftVolume", (JV.int 0)), ("rightVolume", (JV.int 0)), ("musicServiceClass", JV.null), ("currentIntent", JV.null)],
    statics := #[],
    methods := #[
        ("nextSong_3", #["Sound", "int", "int"], false, m_nextSong_3), 
        ("reset_0", #[], false, m_reset_0), 
        ("process_0", #[], false, m_process_0), 
        ("show_0", #[], false, m_show_0), 
        ("startNewSong_0", #[], false, m_startNewSong_0), 
        ("stop_0", #[], false, m_stop_0), 
        ("pause_2", #["Activity", "Class"], true, m_pause_2), 
        ("resume_2", #["Activity", "Class"], true, m_resume_2), 
        ("jinit_2", #["Class", "BasicArrayList"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MusicManager


