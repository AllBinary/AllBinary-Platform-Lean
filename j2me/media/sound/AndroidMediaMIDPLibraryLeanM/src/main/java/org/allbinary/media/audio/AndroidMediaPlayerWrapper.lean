-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidMediaPlayerWrapper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "mediaPlayer" (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AndroidMediaPlayerWrapper" "NULL_ANDROID_MEDIA_PLAYER_WRAPPER" (<- JR.callStatic "AndroidMediaPlayerWrapper" "createPlayerWrapper_0" #[])
    pure JV.null


def m_createPlayerWrapper_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.new "AndroidMediaPlayerWrapper" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw (<- JR.new "RuntimeException" #[])
        else
            throw jex0
    pure JV.null


def m_setLoopCount_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "BasicPlayer" this "setLoopCount_1" #[l_count])
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "mediaPlayer") (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")) (do pure (<- JR.ne (<- JR.getField this "mediaPlayer") JV.null))) then
        if JR.truth (<- JR.eq l_count (JV.int 0)) then
            let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "setLooping_1" #[(JV.bool false)])
            pure ()
        else
            pure ()
        pure ()
    pure JV.null


def m_addPlayerListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_playerListener : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BasicPlayer" this "addPlayerListener_1" #[l_playerListener])
    pure JV.null


def m_removePlayerListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_playerListener : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BasicPlayer" this "removePlayerListener_1" #[l_playerListener])
    pure JV.null


def m_getState_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getField this "mediaPlayer") "isPlaying_0" #[]) then
        return (JR.asI (<- JR.getStatic "Player" "STARTED"))
    else
        return (JR.asI (<- JR.getStatic "Player" "PREFETCHED"))
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "release_0" #[])
        JR.setField this "mediaPlayer" (<- JR.getStatic "NullAndroidCanvas" "NULL_MEDIA_PLAYER")
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "CLOSE"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getField this "mediaPlayer") "isPlaying_0" #[]) then
            let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "pause_0" #[])
            let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "seekTo_1" #[(JV.int 0)])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "start_0" #[])
        let _ := (<- JR.callSuper "BasicPlayer" this "start_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "START_METHOD_NAME"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "stop_0" #[])
        let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "prepare_0" #[])
        let _ := (<- JR.callSuper "BasicPlayer" this "stop_0" #[])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "EXCEPTION"), this, (JV.str "stop"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "LineEvent: ") l_event), this, (<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "UPDATE")])
    let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "AndroidMediaPlayerWrapper" "listenersList") "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_listener : JV := (<- JR.aget (<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "listenersList") "objectArray") l_index)
            let _ := (<- JR.call l_listener "playerUpdate_3" #[this, l_event, (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_setVolume_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "setVolume_2" #[(<- JR.div ((JR.toF l_leftVolume)) (JV.float 100.0)), (<- JR.div ((JR.toF l_rightVolume)) (JV.float 100.0))])
    pure JV.null


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JR.toJ (<- JR.call (<- JR.getField this "mediaPlayer") "getDuration_0" #[])))


def m_setMediaPlayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaPlayer : JV := (JR.arg jargs 0)
    JR.setField this "mediaPlayer" l_mediaPlayer
    pure JV.null


def m_getMediaPlayer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "mediaPlayer")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicPlayer" this #[]
    let _ <- jfields this
    try
        if JR.truth (<- JR.eq l_resource (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")) then
            pure ()
        else
            let mut l_resourceUtil : JV := (<- JR.callStatic "ResourceUtil" "getInstance_0" #[])
            let mut l_mediaPlayer : JV := (<- JR.callStatic "MediaPlayer" "create_2" #[(<- JR.call l_resourceUtil "getContext_0" #[]), (<- JR.call (<- JR.call l_resourceUtil "getResourceId_1" #[l_resource]) "intValue_0" #[])])
            if JR.truth (<- JR.eq l_mediaPlayer JV.null) then
                throw (<- JR.new "Exception" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Failed to create media player for: ")]) "append_1" #[l_resource]) "append_1" #[(JV.str " with id: ")]) "append_1" #[(<- JR.call (<- JR.call l_resourceUtil "getResourceId_1" #[l_resource]) "toString_0" #[])]) "toString_0" #[])])
            let _ := (<- JR.call this "setMediaPlayer_1" #[l_mediaPlayer])
            let _ := (<- JR.call (<- JR.getField this "mediaPlayer") "setLooping_1" #[(JV.bool false)])
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "EXCEPTION_LABEL") l_resource), this, (<- JR.getField (<- JR.getInherited this "AndroidMediaPlayerWrapper" "commonStrings") "CONSTRUCTOR"), l_e])
            throw l_e
        else
            throw jex1
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapper",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapper",
    super := "BasicPlayer",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("mediaPlayer", JV.null)],
    statics := #[("NULL_ANDROID_MEDIA_PLAYER_WRAPPER", JV.null)],
    methods := #[
        ("createPlayerWrapper_0", #[], true, m_createPlayerWrapper_0), 
        ("setLoopCount_1", #["int"], false, m_setLoopCount_1), 
        ("addPlayerListener_1", #["PlayerListener"], false, m_addPlayerListener_1), 
        ("removePlayerListener_1", #["PlayerListener"], false, m_removePlayerListener_1), 
        ("getState_0", #[], false, m_getState_0), 
        ("close_0", #[], false, m_close_0), 
        ("start_0", #[], false, m_start_0), 
        ("stop_0", #[], false, m_stop_0), 
        ("update_1", #["String"], false, m_update_1), 
        ("setVolume_2", #["int", "int"], false, m_setVolume_2), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("setMediaPlayer_1", #["MediaPlayer"], false, m_setMediaPlayer_1), 
        ("getMediaPlayer_0", #[], false, m_getMediaPlayer_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapper


