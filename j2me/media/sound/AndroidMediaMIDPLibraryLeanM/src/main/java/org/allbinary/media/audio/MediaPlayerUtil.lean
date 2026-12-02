-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MediaPlayerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MediaPlayerUtil" "instance" (<- JR.new "MediaPlayerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MediaPlayerUtil" "instance")


def m_waitForMediaPlayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mediaPlayer : JV := (JR.arg jargs 0)
    let mut l_MESSAGE : JV := (JV.str "Not Stopped Waiting")
    let mut l_METHOD_NAME : JV := (JV.str "wait")
    let mut l_index : JV := (JR.asI (JV.int 0))
    repeat
        if !(JR.truth (<- JR.cand (<- JR.call l_mediaPlayer "isPlaying_0" #[]) (do pure (<- JR.lt l_index (JV.int 50))))) then break
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_MESSAGE, this, l_METHOD_NAME])
        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 100)])
        l_index := (JR.inc l_index)
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MediaPlayerUtil",
    javaName := "org.allbinary.media.audio.MediaPlayerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("waitForMediaPlayer_1", #["MediaPlayer"], false, m_waitForMediaPlayer_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MediaPlayerUtil


