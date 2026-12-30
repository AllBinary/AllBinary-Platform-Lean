-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AllBinaryMediaManager

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AllBinaryMediaManager" "CLASS_LOCK_OBJECT" (<- JR.new "SynchObject" #[])
    pure JV.null


def m_isMuted_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_setMuted_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aMuted : JV := (JR.arg jargs 0)
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_soundsFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonString : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonString "START"), (<- JR.getStatic "AllBinaryMediaManager" "THIS"), (<- JR.getField l_commonString "INIT")])
    let _ := (<- JR.call (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "addNormalPortion_2" #[(JV.int 50), (JV.str "Media Manager")])
    let _ := (<- JR.call (<- JR.new "Sounds" #[l_soundsFactoryInterface]) "init_0" #[])
    pure JV.null


def m_shutdown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_soundsFactoryInterface : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.new "Sounds" #[l_soundsFactoryInterface]) "stopAll_0" #[])
    let _ := (<- JR.call (<- JR.new "Sounds" #[l_soundsFactoryInterface]) "closeAll_0" #[])
    let _ := (<- JR.call (<- JR.callStatic "TsUtil" "getInstance_0" #[]) "gc_0" #[])
    pure JV.null


def m_createPlayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne l_resource JV.null) (do pure (<- JR.ne (<- JR.getStatic "Manager" "TONE_DEVICE_LOCATOR") JV.null))) (do pure (<- JR.call l_resource "startsWith_1" #[(<- JR.getStatic "Manager" "TONE_DEVICE_LOCATOR")]))) then
        return (<- JR.callStatic "AllBinaryMediaManager" "createPlayerFromInputStream_2" #[(<- JR.new "ByteArrayInputStream" #[(<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_BYTE_ARRAY")]), (<- JR.call (<- JR.getField (<- JR.callStatic "AudioContentTypeDataFactory" "getInstance_0" #[]) "MIME_AUDIO_TONE") "getName_0" #[])])
    else
        if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "SOUND")]) then
            try
                let mut l_inputStream : JV := (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getResourceAsStream_1" #[l_resource])
                let mut l_bufferedInputStream : JV := (<- JR.new "BufferedInputStream" #[l_inputStream])
                return (<- JR.new "PCClipWavPlayer" #[l_bufferedInputStream])
            catch jex0 =>
                if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                    let mut l_e : JV := jex0
                    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
                    let mut l_commonString : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                    let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.getField l_commonString "EXCEPTION"), (<- JR.getStatic "AllBinaryMediaManager" "THIS"), (<- JR.getStatic "AllBinaryMediaManager" "CREATE_PLAYER"), l_e])
                    return (<- JR.getStatic "NoPlayer" "NO_PLAYER")
                else
                    throw jex0
            pure ()
        else
            return (<- JR.getStatic "NoPlayer" "NO_PLAYER")
    pure JV.null


def m_createPlayerFromInputStream_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stream : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.arg jargs 1)
    throw (<- JR.new "MediaException" #[(JV.str "No Impl")])


def m_playTone_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frequency : JV := (JR.asI (JR.arg jargs 0))
    let mut l_time : JV := (JR.asI (JR.arg jargs 1))
    let mut l_volume : JV := (JR.asI (JR.arg jargs 2))
    let jmonitor <- JR.enterMonitor (<- JR.getStatic "AllBinaryMediaManager" "CLASS_LOCK_OBJECT")
    try
        throw (<- JR.new "MediaException" #[(JV.str "No Impl")])
    finally
        JR.leaveMonitor jmonitor
    pure JV.null


def m_isInitialized_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AllBinaryMediaManager",
    javaName := "org.allbinary.media.audio.AllBinaryMediaManager",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("CLASS_LOCK_OBJECT", JV.null), ("THIS", (JV.str "AllBinaryMediaManagerPC")), ("CREATE_PLAYER", (JV.str "createPlayer"))],
    methods := #[
        ("isMuted_0", #[], true, m_isMuted_0), 
        ("setMuted_1", #["boolean"], true, m_setMuted_1), 
        ("update_0", #[], true, m_update_0), 
        ("init_1", #["SoundsFactoryInterface"], true, m_init_1), 
        ("shutdown_1", #["SoundsFactoryInterface"], true, m_shutdown_1), 
        ("createPlayer_1", #["String"], true, m_createPlayer_1), 
        ("createPlayerFromInputStream_2", #["InputStream", "String"], true, m_createPlayerFromInputStream_2), 
        ("playTone_3", #["int", "int", "int"], true, m_playTone_3), 
        ("isInitialized_0", #[], true, m_isInitialized_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AllBinaryMediaManager


