-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullAudioFormat

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullAudioFormat" "NULL_AUDIO_FORMAT" (<- JR.new "AudioFormat" #[(<- JR.getField (<- JR.getStatic "AudioFormat" "Encoding") "PCM_UNSIGNED"), (JV.float 0.0), (JV.int 0), (JV.int 0), (JV.int 0), (JV.float 0.0), (JV.bool false)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullAudioFormat",
    javaName := "org.allbinary.media.audio.NullAudioFormat",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_AUDIO_FORMAT", JV.null)],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullAudioFormat


