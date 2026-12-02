-- Generated Code Do Not Modify
-- package org.allbinary.media.audio
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullClip

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullClip" "NULL_CONTROL" (<- JR.new "NullJ2SEControl" #[(<- JR.getField (<- JR.getStatic "BooleanControl" "Type") "MUTE")])
    pure JV.null


def m_open_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_format : JV := (JR.arg jargs 0)
    let mut l_data : JV := (JR.arg jargs 1)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 2))
    let mut l_bufferSize : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_open_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stream : JV := (JR.arg jargs 0)
    pure JV.null


def m_getFrameLength_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_getMicrosecondLength_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JV.long 0))


def m_setFramePosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frames : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_setMicrosecondPosition_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_microseconds : JV := (JR.asJ (JR.arg jargs 0))
    pure JV.null


def m_setLoopPoints_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.asI (JR.arg jargs 0))
    let mut l_end : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_loop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_count : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_drain_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_flush_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_start_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_stop_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_isActive_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getFormat_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NullAudioFormat" "NULL_AUDIO_FORMAT")


def m_getBufferSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_available_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_getFramePosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_getLongFramePosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JV.long 0))


def m_getMicrosecondPosition_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JV.long 0))


def m_getLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asF (JV.float 0.0))


def m_getLineInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "DataLine_Info" #[(<- JR.callInherited this "NullClip" "getClass_0" #[]), (<- JR.getStatic "NullAudioFormat" "NULL_AUDIO_FORMAT")])


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_isOpen_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getControls_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.newArray "L" 1 #[(JV.int 0)])


def m_isControlSupported_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_control : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_getControl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_control : JV := (JR.arg jargs 0)
    return (<- JR.getStatic "NullClip" "NULL_CONTROL")


def m_addLineListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listener : JV := (JR.arg jargs 0)
    pure JV.null


def m_removeLineListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listener : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullClip",
    javaName := "org.allbinary.media.audio.NullClip",
    super := "Object",
    interfaces := #["Clip"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_CONTROL", JV.null)],
    methods := #[
        ("open_4", #["AudioFormat", "byteArr", "int", "int"], false, m_open_4), 
        ("open_1", #["AudioInputStream"], false, m_open_1), 
        ("getFrameLength_0", #[], false, m_getFrameLength_0), 
        ("getMicrosecondLength_0", #[], false, m_getMicrosecondLength_0), 
        ("setFramePosition_1", #["int"], false, m_setFramePosition_1), 
        ("setMicrosecondPosition_1", #["long"], false, m_setMicrosecondPosition_1), 
        ("setLoopPoints_2", #["int", "int"], false, m_setLoopPoints_2), 
        ("loop_1", #["int"], false, m_loop_1), 
        ("drain_0", #[], false, m_drain_0), 
        ("flush_0", #[], false, m_flush_0), 
        ("start_0", #[], false, m_start_0), 
        ("stop_0", #[], false, m_stop_0), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("isActive_0", #[], false, m_isActive_0), 
        ("getFormat_0", #[], false, m_getFormat_0), 
        ("getBufferSize_0", #[], false, m_getBufferSize_0), 
        ("available_0", #[], false, m_available_0), 
        ("getFramePosition_0", #[], false, m_getFramePosition_0), 
        ("getLongFramePosition_0", #[], false, m_getLongFramePosition_0), 
        ("getMicrosecondPosition_0", #[], false, m_getMicrosecondPosition_0), 
        ("getLevel_0", #[], false, m_getLevel_0), 
        ("getLineInfo_0", #[], false, m_getLineInfo_0), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("isOpen_0", #[], false, m_isOpen_0), 
        ("getControls_0", #[], false, m_getControls_0), 
        ("isControlSupported_1", #["Type"], false, m_isControlSupported_1), 
        ("getControl_1", #["Type"], false, m_getControl_1), 
        ("addLineListener_1", #["LineListener"], false, m_addLineListener_1), 
        ("removeLineListener_1", #["LineListener"], false, m_removeLineListener_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullClip


