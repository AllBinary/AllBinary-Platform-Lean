-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BaseMusicService

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "commonStateStrings" (<- JR.callStatic "CommonStateStrings" "getInstance_0" #[])
    JR.setField this "ALREADY_PLAYING" (JV.str "This is one song per music service")
    JR.setField this "WAITING_FOR_MUSIC_TO_END" (JV.str "Waiting for music to end")
    JR.setField this "player" (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")
    JR.setField this "songId" (JR.asI (JV.int (-1)))
    JR.setField this "leftVolume" (JR.asI (JV.int (-1)))
    JR.setField this "rightVolume" (JR.asI (JV.int (-1)))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onBind_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_intent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "BIND")])
    return JV.null


def m_onCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "CREATE")])
    pure JV.null


def m_onDestroy_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "DESTROY")])
    if JR.truth (<- JR.ne (<- JR.getField this "player") (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "PAUSE")])
        let _ := (<- JR.call (<- JR.getField this "player") "stop_0" #[])
        let _ := (<- JR.call (<- JR.getField this "player") "reset_0" #[])
        let _ := (<- JR.call (<- JR.getField this "player") "release_0" #[])
        pure ()
    pure JV.null


def m_pause_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.ne (<- JR.getField this "player") (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "PAUSE")])
        let _ := (<- JR.call (<- JR.getField this "player") "pause_0" #[])
        pure ()
    pure JV.null


def m_resume_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "player") (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")) (do pure (JR.not (<- JR.call (<- JR.getField this "player") "isPlaying_0" #[])))) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "RESUME")])
        let _ := (<- JR.call (<- JR.getField this "player") "start_0" #[])
        pure ()
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "player" (<- JR.callStatic "MediaPlayer" "create_2" #[this, (<- JR.getField this "songId")])
    let _ := (<- JR.call (<- JR.getField this "player") "setVolume_2" #[(<- JR.div ((JR.toF (<- JR.getField this "leftVolume"))) (JV.float 100.0)), (<- JR.div ((JR.toF (<- JR.getField this "rightVolume"))) (JV.float 100.0))])
    let _ := (<- JR.call (<- JR.getField this "player") "setLooping_1" #[(JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "player") "start_0" #[])
    pure JV.null


def m_onStart_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_intent : JV := (JR.arg jargs 0)
    let mut l_startid : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call this "onStartCommandIntent_1" #[l_intent])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "START")])
    pure JV.null


def m_onStartCommand_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_intent : JV := (JR.arg jargs 0)
    let mut l_flags : JV := (JR.asI (JR.arg jargs 1))
    let mut l_startId : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call this "onStartCommandIntent_1" #[l_intent])
    return (JR.asI (<- JR.getStatic "Service" "START_STICKY"))


def m_onStartCommandIntent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_intent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "ON_START_COMMAND")])
    let mut l_musicStrings : JV := (<- JR.callStatic "MusicStrings" "getInstance_0" #[])
    if JR.truth (<- JR.ne l_intent JV.null) then
        let mut l_command : JV := (JR.asI (<- JR.call l_intent "getIntExtra_2" #[(<- JR.getField (<- JR.getField this "commonStateStrings") "ON_START_COMMAND"), (JV.int (-1))]))
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "COMMAND_LABEL") l_command), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "ON_START_COMMAND")])
        if JR.truth (<- JR.eq l_command (JV.int 1)) then
            let _ := (<- JR.call this "pause_0" #[])
            return JV.null
        else
            if JR.truth (<- JR.eq l_command (JV.int 2)) then
                let _ := (<- JR.call this "resume_0" #[])
                return JV.null
            else
                JR.setField this "songId" (JR.asI (<- JR.call l_intent "getIntExtra_2" #[(<- JR.getField l_musicStrings "SONG_EXTRA"), (JV.int (-1))]))
                JR.setField this "leftVolume" (JR.asI (<- JR.call l_intent "getIntExtra_2" #[(<- JR.getField l_musicStrings "LEFT_VOLUME"), (JV.int (-1))]))
                JR.setField this "rightVolume" (JR.asI (<- JR.call l_intent "getIntExtra_2" #[(<- JR.getField l_musicStrings "RIGHT_VOLUME"), (JV.int (-1))]))
                pure ()
        pure ()
    else
        throw (<- JR.new "RuntimeException" #[(JV.str "Started service without intent")])
    if JR.truth (<- JR.ne (<- JR.getField this "songId") (JV.int (-1))) then
        let _ := (<- JR.callStatic "System" "gc_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "player") (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")) (do pure (<- JR.call (<- JR.getField this "player") "isPlaying_0" #[]))) then
            let mut l_player : JV := (<- JR.getField this "player")
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField this "ALREADY_PLAYING"), this, (<- JR.getField (<- JR.getField this "commonStateStrings") "ON_START_COMMAND")])
            let mut l_runnable : JV := (<- JR.new "BaseMusicService_MusicRunnable" #[this, l_player, l_intent])
            let mut l_thread : JV := (<- JR.new "Thread" #[l_runnable])
            let _ := (<- JR.call l_thread "start_0" #[])
            return JV.null
        let _ := (<- JR.call this "start_0" #[])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Service" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BaseMusicService",
    javaName := "org.allbinary.media.audio.music.BaseMusicService",
    super := "Service",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("commonStateStrings", JV.null), ("ALREADY_PLAYING", JV.null), ("WAITING_FOR_MUSIC_TO_END", JV.null), ("player", JV.null), ("songId", (JV.int 0)), ("leftVolume", (JV.int 0)), ("rightVolume", (JV.int 0))],
    statics := #[],
    methods := #[
        ("onBind_1", #["Intent"], false, m_onBind_1), 
        ("onCreate_0", #[], false, m_onCreate_0), 
        ("onDestroy_0", #[], false, m_onDestroy_0), 
        ("pause_0", #[], false, m_pause_0), 
        ("resume_0", #[], false, m_resume_0), 
        ("start_0", #[], false, m_start_0), 
        ("onStart_2", #["Intent", "int"], false, m_onStart_2), 
        ("onStartCommand_3", #["Intent", "int", "int"], false, m_onStartCommand_3), 
        ("onStartCommandIntent_1", #["Intent"], false, m_onStartCommandIntent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseMusicService


namespace jclass_BaseMusicService_MusicRunnable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_commonStateStrings : JV := (<- JR.callStatic "CommonStateStrings" "getInstance_0" #[])
    try
        repeat
            if !(JR.truth (<- JR.call (<- JR.getField this "player") "isPlaying_0" #[])) then break
            let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField (<- JR.getField this "baseMusicService") "WAITING_FOR_MUSIC_TO_END"), this, (<- JR.getField l_commonStateStrings "ON_START_COMMAND")])
            let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 1200)])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "baseMusicService") "onStartCommandIntent_1" #[(<- JR.getField this "intent")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (<- JR.getField l_commonStateStrings "ON_START_COMMAND"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_baseMusicService : JV := (JR.arg jargs 0)
    let mut l_player : JV := (JR.arg jargs 1)
    let mut l_intent : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "ARunnable" this #[]
    let _ <- jfields this
    JR.setField this "baseMusicService" l_baseMusicService
    JR.setField this "player" l_player
    JR.setField this "intent" l_intent
    pure this

initialize JR.registerClass {
    name := "BaseMusicService_MusicRunnable",
    javaName := "org.allbinary.media.audio.music.BaseMusicService$MusicRunnable",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("baseMusicService", JV.null), ("player", JV.null), ("intent", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_3", #["BaseMusicService", "MediaPlayer", "Intent"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseMusicService_MusicRunnable


