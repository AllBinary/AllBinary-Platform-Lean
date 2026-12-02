-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion.api1
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GameInputMotionEventProcessorAPI1

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "motionRecognizer" (<- JR.new "AllMotionRecognizer" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GameInputMotionEventProcessorAPI1" "instance" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "GameInputMotionEventProcessorAPI1" "instance") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GameInputMotionEventProcessorAPI1" "instance" (<- JR.new "GameInputMotionEventProcessorAPI1" #[])
        pure ()
    return (<- JR.getStatic "GameInputMotionEventProcessorAPI1" "instance")


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionEvent : JV := (JR.arg jargs 0)
    try
        let mut l_x : JV := (JR.asI (<- JR.call l_motionEvent "getX_0" #[]))
        let mut l_y : JV := (JR.asI (<- JR.call l_motionEvent "getY_0" #[]))
        let mut l_action : JV := (JR.asI (<- JR.call l_motionEvent "getAction_0" #[]))
        if JR.truth (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_DOWN")) then
            let _ := (<- JR.call (<- JR.getField this "motionRecognizer") "processStartMotionEvent_4" #[l_x, l_y, (<- JR.call l_motionEvent "getDeviceId_0" #[]), (JV.int 0)])
            pure ()
        else
            if JR.truth (<- JR.cor (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_UP")) (do pure (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_CANCEL")))) then
                let _ := (<- JR.call (<- JR.getField this "motionRecognizer") "processEndMotionEvent_4" #[l_x, l_y, (<- JR.call l_motionEvent "getDeviceId_0" #[]), (JV.int 0)])
                pure ()
            else
                if JR.truth (<- JR.eq l_action (<- JR.getStatic "MotionEvent" "ACTION_MOVE")) then
                    let _ := (<- JR.call (<- JR.getField this "motionRecognizer") "processDraggedMotionEvent_4" #[l_x, l_y, (<- JR.call l_motionEvent "getDeviceId_0" #[]), (JV.int 0)])
                    pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GameInputMotionEventProcessorAPI1" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "GameInputMotionEventProcessorAPI1" "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseGameInputMotionEventProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GameInputMotionEventProcessorAPI1",
    javaName := "org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1",
    super := "BaseGameInputMotionEventProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("motionRecognizer", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_1", #["MotionEvent"], false, m_process_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GameInputMotionEventProcessorAPI1


