-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BaseGameInputMotionEventProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_addListener_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGesturesHandler : JV := (<- JR.callStatic "BasicMotionGesturesHandler" "getInstance_0" #[])
    let _ := (<- JR.call l_motionGesturesHandler "addListenerInterface_1" #[(<- JR.getField this "gameMotionGestureListener")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MotionEventProcessor" this #[]
    let _ <- jfields this
    JR.setField this "gameMotionGestureListener" (<- JR.new "GameMotionGestureListener" #[(<- JR.callStatic "MotionGestureReceiveInterfaceFactory" "getInstance_0" #[])])
    let _ := (<- JR.call this "addListener_0" #[])
    pure this

initialize JR.registerClass {
    name := "BaseGameInputMotionEventProcessor",
    javaName := "org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor",
    super := "MotionEventProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("gameMotionGestureListener", JV.null)],
    statics := #[],
    methods := #[
        ("process_1", #["MotionEvent"], false, m_process_1), 
        ("addListener_0", #[], false, m_addListener_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BaseGameInputMotionEventProcessor


