-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TrackballGameInputMotionEventProcessor

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "listener" (<- JR.new "SingleKeyPressGameKeyFromMotionGestureEventListener" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TrackballGameInputMotionEventProcessor" "PROCESSOR" (<- JR.new "TrackballGameInputMotionEventProcessor" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TrackballGameInputMotionEventProcessor" "PROCESSOR")


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionEvent : JV := (JR.arg jargs 0)
    try
        let mut l_x : JV := (JR.asF (<- JR.call l_motionEvent "getX_0" #[]))
        let mut l_y : JV := (JR.asF (<- JR.call l_motionEvent "getY_0" #[]))
        if JR.truth (<- JR.lt l_x (JV.float 0.0)) then
            let _ := (<- JR.call (<- JR.getField this "listener") "onCompleteMotionGestureInputEvent_1" #[(<- JR.callStatic "LeftTrackballInputToGameKeyEventAction" "getInstance_0" #[])])
            pure ()
        else
            if JR.truth (<- JR.gt l_x (JV.float 0.0)) then
                let _ := (<- JR.call (<- JR.getField this "listener") "onCompleteMotionGestureInputEvent_1" #[(<- JR.callStatic "RightTrackballInputToGameKeyEventAction" "getInstance_0" #[])])
                pure ()
        if JR.truth (<- JR.lt l_y (JV.float 0.0)) then
            let _ := (<- JR.call (<- JR.getField this "listener") "onCompleteMotionGestureInputEvent_1" #[(<- JR.callStatic "UpTrackballInputToGameKeyEventAction" "getInstance_0" #[])])
            pure ()
        else
            if JR.truth (<- JR.gt l_y (JV.float 0.0)) then
                let _ := (<- JR.call (<- JR.getField this "listener") "onCompleteMotionGestureInputEvent_1" #[(<- JR.callStatic "DownTrackballInputToGameKeyEventAction" "getInstance_0" #[])])
                pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "MotionEventProcessor" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TrackballGameInputMotionEventProcessor",
    javaName := "org.allbinary.android.input.motion.TrackballGameInputMotionEventProcessor",
    super := "MotionEventProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("listener", JV.null), ("commonStrings", JV.null)],
    statics := #[("PROCESSOR", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_1", #["MotionEvent"], false, m_process_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TrackballGameInputMotionEventProcessor


