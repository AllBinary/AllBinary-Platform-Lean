-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidMediaPlayerWrapperListener

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "androidMediaPlayerWrapper" (<- JR.getStatic "AndroidMediaPlayerWrapper" "NULL_ANDROID_MEDIA_PLAYER_WRAPPER")
    JR.setField this "mOnBufferingUpdateListener" (<- JR.newWith "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener" this #[] #[this])
    JR.setField this "mOnPreparedListener" (<- JR.newWith "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener" this #[] #[this])
    JR.setField this "mOnErrorListener" (<- JR.newWith "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener" this #[] #[this])
    JR.setField this "mOnCompletionListener" (<- JR.newWith "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener" this #[] #[this])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidMediaPlayerWrapper : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
        JR.setField this "androidMediaPlayerWrapper" l_androidMediaPlayerWrapper
        let mut l_mediaPlayer : JV := (<- JR.call l_androidMediaPlayerWrapper "getMediaPlayer_0" #[])
        let _ := (<- JR.call l_mediaPlayer "setOnCompletionListener_1" #[(<- JR.getField this "mOnCompletionListener")])
        let _ := (<- JR.call l_mediaPlayer "setOnBufferingUpdateListener_1" #[(<- JR.getField this "mOnBufferingUpdateListener")])
        let _ := (<- JR.call l_mediaPlayer "setOnPreparedListener_1" #[(<- JR.getField this "mOnPreparedListener")])
        let _ := (<- JR.call l_mediaPlayer "setOnErrorListener_1" #[(<- JR.getField this "mOnErrorListener")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("androidMediaPlayerWrapper", JV.null), ("mOnBufferingUpdateListener", JV.null), ("mOnPreparedListener", JV.null), ("mOnErrorListener", JV.null), ("mOnCompletionListener", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["AndroidMediaPlayerWrapper"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener


namespace jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onBufferingUpdate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaPlayer : JV := (JR.arg jargs 0)
    let mut l_i : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnBufferingUpdateListener",
    super := "Object",
    interfaces := #["MediaPlayer_OnBufferingUpdateListener"],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("onBufferingUpdate_2", #["MediaPlayer", "int"], false, m_onBufferingUpdate_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener


namespace jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onPrepared_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mp : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnPreparedListener",
    super := "Object",
    interfaces := #["MediaPlayer_OnPreparedListener"],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("onPrepared_1", #["MediaPlayer"], false, m_onPrepared_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener


namespace jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onError_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mp : JV := (JR.arg jargs 0)
    let mut l_what : JV := (JR.asI (JR.arg jargs 1))
    let mut l_extra : JV := (JR.asI (JR.arg jargs 2))
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnErrorListener",
    super := "Object",
    interfaces := #["MediaPlayer_OnErrorListener"],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("onError_3", #["MediaPlayer", "int", "int"], false, m_onError_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener


namespace jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onCompletion_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mp : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnCompletionListener",
    super := "Object",
    interfaces := #["MediaPlayer_OnCompletionListener"],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("onCompletion_1", #["MediaPlayer"], false, m_onCompletion_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener


namespace jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener

def jfields (this : JV) : JM JV := do
    JR.setField this "ON_BUFFERING_UPDATE" (JV.str "onBufferingUpdate()")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onBufferingUpdate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaPlayer : JV := (JR.arg jargs 0)
    let mut l_i : JV := (JR.asI (JR.arg jargs 1))
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Update buffer: ")]) "appendint_1" #[l_i]) "append_1" #[(JV.str "%")]) "toString_0" #[]), this, (<- JR.getField this "ON_BUFFERING_UPDATE")])
    let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidMediaPlayerWrapperListener") "androidMediaPlayerWrapper") "update_1" #[(<- JR.getStatic "PlayerListener" "DEVICE_UNAVAILABLE")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidMediaPlayerWrapperListener : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener" this #[]
    let _ <- jfields this
    JR.setField this "androidMediaPlayerWrapperListener" l_androidMediaPlayerWrapperListener
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnBufferingUpdateListener",
    super := "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("ON_BUFFERING_UPDATE", JV.null), ("androidMediaPlayerWrapperListener", JV.null)],
    statics := #[],
    methods := #[
        ("onBufferingUpdate_2", #["MediaPlayer", "int"], false, m_onBufferingUpdate_2), 
        ("jinit_1", #["AndroidMediaPlayerWrapperListener"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener


namespace jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener

def jfields (this : JV) : JM JV := do
    JR.setField this "ON_PREPARE" (JV.str "onPrepare()")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onPrepared_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mp : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField this "ON_PREPARE")])
    let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidMediaPlayerWrapperListener") "androidMediaPlayerWrapper") "update_1" #[(<- JR.getStatic "PlayerListener" "DEVICE_AVAILABLE")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidMediaPlayerWrapperListener : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener" this #[]
    let _ <- jfields this
    JR.setField this "androidMediaPlayerWrapperListener" l_androidMediaPlayerWrapperListener
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnPreparedListener",
    super := "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("ON_PREPARE", JV.null), ("androidMediaPlayerWrapperListener", JV.null)],
    statics := #[],
    methods := #[
        ("onPrepared_1", #["MediaPlayer"], false, m_onPrepared_1), 
        ("jinit_1", #["AndroidMediaPlayerWrapperListener"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener


namespace jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener

def jfields (this : JV) : JM JV := do
    JR.setField this "ON_ERROR" (JV.str "onError()")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onError_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mp : JV := (JR.arg jargs 0)
    let mut l_what : JV := (JR.asI (JR.arg jargs 1))
    let mut l_extra : JV := (JR.asI (JR.arg jargs 2))
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START_LABEL")]) "append_1" #[(JV.str "What: ")]) "appendint_1" #[l_what]) "append_1" #[(JV.str " Extra: ")]) "appendint_1" #[l_extra]) "toString_0" #[]), this, (<- JR.getField this "ON_ERROR")])
    let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidMediaPlayerWrapperListener") "androidMediaPlayerWrapper") "update_1" #[(<- JR.getStatic "PlayerListener" "ERROR")])
    return (JV.bool true)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidMediaPlayerWrapperListener : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener" this #[]
    let _ <- jfields this
    JR.setField this "androidMediaPlayerWrapperListener" l_androidMediaPlayerWrapperListener
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnErrorListener",
    super := "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("ON_ERROR", JV.null), ("androidMediaPlayerWrapperListener", JV.null)],
    statics := #[],
    methods := #[
        ("onError_3", #["MediaPlayer", "int", "int"], false, m_onError_3), 
        ("jinit_1", #["AndroidMediaPlayerWrapperListener"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener


namespace jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener

def jfields (this : JV) : JM JV := do
    JR.setField this "ON_COMPLETE" (JV.str "onComplete()")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onCompletion_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mp : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (<- JR.getField this "ON_COMPLETE")])
    let _ := (<- JR.call (<- JR.getField (<- JR.getField this "androidMediaPlayerWrapperListener") "androidMediaPlayerWrapper") "update_1" #[(<- JR.getStatic "PlayerListener" "END_OF_MEDIA")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_androidMediaPlayerWrapperListener : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener" this #[]
    let _ <- jfields this
    JR.setField this "androidMediaPlayerWrapperListener" l_androidMediaPlayerWrapperListener
    pure this

initialize JR.registerClass {
    name := "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener",
    javaName := "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnCompletionListener",
    super := "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("ON_COMPLETE", JV.null), ("androidMediaPlayerWrapperListener", JV.null)],
    statics := #[],
    methods := #[
        ("onCompletion_1", #["MediaPlayer"], false, m_onCompletion_1), 
        ("jinit_1", #["AndroidMediaPlayerWrapperListener"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener


