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
    let _ := (<- JR.callStatic "AllBinaryMediaManager" "shutdown_1" #[l_soundsFactoryInterface])
    let _ := (<- JR.call (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "addNormalPortion_2" #[(JV.int 50), (JV.str "Media Manager")])
    let _ := (<- JR.call (<- JR.callStatic "TsUtil" "getInstance_0" #[]) "gc_0" #[])
    let _ := (<- JR.call (<- JR.new "Sounds" #[l_soundsFactoryInterface]) "init_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonString "END"), (<- JR.getStatic "AllBinaryMediaManager" "THIS"), (<- JR.getField l_commonString "INIT")])
    pure JV.null


def m_shutdown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_soundsFactoryInterface : JV := (JR.arg jargs 0)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonString : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonString "START"), (<- JR.getStatic "AllBinaryMediaManager" "THIS"), (JV.str "shutdown")])
    if JR.truth (<- JR.call l_soundsFactoryInterface "isInitialized_0" #[]) then
        let _ := (<- JR.call (<- JR.new "Sounds" #[l_soundsFactoryInterface]) "stopAll_0" #[])
        let mut l_soundInterfaceArray : JV := (<- JR.call l_soundsFactoryInterface "getSoundInterfaceArray_0" #[])
        let mut l_player : JV := JV.null
        let mut l_player2 : JV := JV.null
        let mut l_androidMediaPlayerWrapper : JV := JV.null
        if true then
            let mut l_i : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_i (<- JR.alen l_soundInterfaceArray))) then break
                if JR.truth (<- JR.ne (<- JR.aget l_soundInterfaceArray l_i) JV.null) then
                    l_player := (<- JR.call (<- JR.aget l_soundInterfaceArray l_i) "getPlayerP_0" #[])
                    if JR.truth (<- JR.ne l_player JV.null) then
                        l_player2 := (<- JR.call (l_player) "getPlayerP_0" #[])
                        if JR.truth (<- JR.instanceOf l_player2 "AndroidMediaPlayerWrapper") then
                            l_androidMediaPlayerWrapper := l_player2
                            let _ := (<- JR.call (<- JR.callStatic "MediaPlayerUtil" "getInstance_0" #[]) "waitForMediaPlayer_1" #[(<- JR.call l_androidMediaPlayerWrapper "getMediaPlayer_0" #[])])
                            pure ()
                        else
                            throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Unknown Property Player: ") (<- JR.call (<- JR.call l_player "getClass_0" #[]) "getName_0" #[]))])
                        pure ()
                    pure ()
                l_i := (JR.inc l_i)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.new "Sounds" #[l_soundsFactoryInterface]) "closeAll_0" #[])
        let _ := (<- JR.call (<- JR.callStatic "TsUtil" "getInstance_0" #[]) "gc_0" #[])
        let _ := (<- JR.call l_soundsFactoryInterface "setInitialized_1" #[(JV.bool false)])
        JR.setStatic "AllBinaryMediaManager" "mostUsedTotal" (JR.asI (JV.int 0))
        pure ()
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonString "START"), (<- JR.getStatic "AllBinaryMediaManager" "THIS"), (JV.str "shutdown")])
    pure JV.null


def m_createPlayer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resource : JV := (JR.arg jargs 0)
    JR.setStatic "AllBinaryMediaManager" "mostUsedTotal" (JR.inc (<- JR.getStatic "AllBinaryMediaManager" "mostUsedTotal"))
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "Features" "getInstance_0" #[]) "isFeature_1" #[(<- JR.getField (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[]) "SOUND")]) then
        try
            return (<- JR.new "AndroidMediaPlayerWrapper" #[l_resource])
        catch jex0 =>
            if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                let mut l_e : JV := jex0
                let _ := (<- JR.call l_logUtil "put_4" #[(<- JR.concat (<- JR.concat (JV.str "Could not create AndroidMediaPlayerWrapper using NoPlayer at ") (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "TOTAL_LABEL")) (<- JR.getStatic "AllBinaryMediaManager" "mostUsedTotal")), (<- JR.getStatic "AllBinaryMediaManager" "THIS"), (JV.str "createPlayer"), l_e])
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
    throw (<- JR.new "MediaException" #[(JV.str "No Input Stream Player")])


def m_playTone_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frequency : JV := (JR.asI (JR.arg jargs 0))
    let mut l_time : JV := (JR.asI (JR.arg jargs 1))
    let mut l_volume : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "MediaException" #[(JV.str "No Tone Player")])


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
    statics := #[("THIS", (JV.str "AllBinaryMediaManagerAndroid")), ("mostUsedTotal", (JR.asI (JV.int 0)))],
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


