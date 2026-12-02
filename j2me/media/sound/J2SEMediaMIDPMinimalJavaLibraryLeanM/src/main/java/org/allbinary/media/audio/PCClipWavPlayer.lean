-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PCClipWavPlayer

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "MusicThreadPool" "getInstance_0" #[]) "runTask_1" #[(<- JR.newWith "PCClipWavPlayer_jAnon1" this #[] #[])])
    pure JV.null


def m_close2_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "clip") "drain_0" #[])
    let _ := (<- JR.call (<- JR.getField this "clip") "flush_0" #[])
    let _ := (<- JR.call (<- JR.getField this "clip") "close_0" #[])
    pure JV.null


def m_getContentType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "MusicThreadPool" "getInstance_0" #[]) "runTask_1" #[(<- JR.newWith "PCClipWavPlayer_jAnon2" this #[] #[])])
    pure JV.null


def m_start2_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "clip") "setFramePosition_1" #[(JV.int 0)])
    let _ := (<- JR.call (<- JR.getField this "clip") "loop_1" #[(<- JR.callInherited this "PCClipWavPlayer" "getLoopCount_0" #[])])
    let _ := (<- JR.call (<- JR.getField this "clip") "start_0" #[])
    let _ := (<- JR.callSuper "BasicPlayer" this "start_0" #[])
    pure JV.null


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_audioInputStream : JV := (JR.arg jargs 0)
    let mut l_clip : JV := (<- JR.callStatic "AudioSystem" "getClip_0" #[])
    let _ := (<- JR.call l_clip "addLineListener_1" #[this])
    let _ := (<- JR.call l_clip "open_1" #[l_audioInputStream])
    return l_clip


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "MusicThreadPool" "getInstance_0" #[]) "runTask_1" #[(<- JR.newWith "PCClipWavPlayer_jAnon3" this #[] #[])])
    pure JV.null


def m_stop2_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "clip") "stop_0" #[])
    let _ := (<- JR.callSuper "BasicPlayer" this "stop_0" #[])
    pure JV.null


def m_getControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_controlType : JV := (JR.arg jargs 0)
    return (<- JR.new "NullControl" #[])


def m_getControls_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.newArray "L" 1 #[(JV.int 0)])


def m_setVolume_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_leftVolume : JV := (JR.asI (JR.arg jargs 0))
    let mut l_rightVolume : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call this "setVolumeF_1" #[(<- JR.div ((JR.toF l_leftVolume)) (JV.float 100.0))])
    pure JV.null


def m_getVolume_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_masterGainFloatControl : JV := (<- JR.call (<- JR.getField this "clip") "getControl_1" #[(<- JR.getField (<- JR.getStatic "FloatControl" "Type") "MASTER_GAIN")])
    return (JR.asF (JR.toF (<- JR.callStatic "Math" "pow_2" #[(JV.float 10.0), (<- JR.div (<- JR.call l_masterGainFloatControl "getValue_0" #[]) (JV.float 20.0))])))


def m_setVolumeF_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_volume : JV := (JR.asF (JR.arg jargs 0))
    if JR.truth (<- JR.cor (<- JR.lt l_volume (JV.float 0.0)) (do pure (<- JR.gt l_volume (JV.float 1.0)))) then
        throw (<- JR.new "IllegalArgumentException" #[(<- JR.concat (JV.str "Volume: ") l_volume)])
    let mut l_masterGainFloatControl : JV := (<- JR.call (<- JR.getField this "clip") "getControl_1" #[(<- JR.getField (<- JR.getStatic "FloatControl" "Type") "MASTER_GAIN")])
    let _ := (<- JR.call l_masterGainFloatControl "setValue_1" #[(<- JR.mul (JV.float 20.0) (JR.toF (<- JR.callStatic "Math" "log10_1" #[l_volume])))])
    pure JV.null


def m_getDuration_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.div (<- JR.call (<- JR.getField this "clip") "getMicrosecondLength_0" #[]) (JV.long 1000)))


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.call l_event "getType_0" #[]) "equals_1" #[(<- JR.getField (<- JR.getStatic "LineEvent" "Type") "STOP")]) then
        let mut l_size : JV := (JR.asI (<- JR.call (<- JR.getInherited this "PCClipWavPlayer" "listenersList") "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_listener : JV := (<- JR.call (<- JR.getInherited this "PCClipWavPlayer" "listenersList") "get_1" #[l_size])
                let _ := (<- JR.call l_listener "playerUpdate_3" #[this, (<- JR.getStatic "PlayerListener" "END_OF_MEDIA"), JV.null])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputStream : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicPlayer" this #[]
    let _ <- jfields this
    let mut l_audioInputStream : JV := (<- JR.new "AudioInputStream" #[(<- JR.new "ByteArrayInputStream" #[(<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_BYTE_ARRAY")]), (<- JR.getStatic "NullAudioFormat" "NULL_AUDIO_FORMAT"), (JV.int 0)])
    let mut l_clip : JV := (<- JR.new "NullClip" #[])
    try
        l_audioInputStream := (<- JR.callStatic "AudioSystem" "getAudioInputStream_1" #[l_inputStream])
        l_clip := (<- JR.call this "create_1" #[l_audioInputStream])
        if JR.truth (<- JR.eq l_clip JV.null) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Clip was null"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "CONSTRUCTOR"), (<- JR.new "Exception" #[])])
            throw (<- JR.new "RuntimeException" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    JR.setField this "audioInputStream" l_audioInputStream
    JR.setField this "clip" l_clip
    pure this

initialize JR.registerClass {
    name := "PCClipWavPlayer",
    javaName := "org.allbinary.media.audio.PCClipWavPlayer",
    super := "BasicPlayer",
    interfaces := #["LineListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("audioInputStream", JV.null), ("clip", JV.null)],
    statics := #[],
    methods := #[
        ("close_0", #[], false, m_close_0), 
        ("close2_0", #[], false, m_close2_0), 
        ("getContentType_0", #[], false, m_getContentType_0), 
        ("start_0", #[], false, m_start_0), 
        ("start2_0", #[], false, m_start2_0), 
        ("create_1", #["AudioInputStream"], false, m_create_1), 
        ("stop_0", #[], false, m_stop_0), 
        ("stop2_0", #[], false, m_stop2_0), 
        ("getControl_1", #["String"], false, m_getControl_1), 
        ("getControls_0", #[], false, m_getControls_0), 
        ("setVolume_2", #["int", "int"], false, m_setVolume_2), 
        ("getVolume_0", #[], false, m_getVolume_0), 
        ("setVolumeF_1", #["float"], false, m_setVolumeF_1), 
        ("getDuration_0", #[], false, m_getDuration_0), 
        ("update_1", #["LineEvent"], false, m_update_1), 
        ("jinit_1", #["InputStream"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCClipWavPlayer


namespace jclass_PCClipWavPlayer_jAnon1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.outer this 1) "close2_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon1" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon1" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PCClipWavPlayer_jAnon1",
    javaName := "org.allbinary.media.audio.PCClipWavPlayer$1",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCClipWavPlayer_jAnon1


namespace jclass_PCClipWavPlayer_jAnon2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.outer this 1) "start2_0" #[])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon2" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon2" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PCClipWavPlayer_jAnon2",
    javaName := "org.allbinary.media.audio.PCClipWavPlayer$2",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCClipWavPlayer_jAnon2


namespace jclass_PCClipWavPlayer_jAnon3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.outer this 1) "stop2_0" #[])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon3" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "PCClipWavPlayer_jAnon3" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ARunnable" this jargs
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PCClipWavPlayer_jAnon3",
    javaName := "org.allbinary.media.audio.PCClipWavPlayer$3",
    super := "ARunnable",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null)],
    statics := #[],
    methods := #[
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PCClipWavPlayer_jAnon3


