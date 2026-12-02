-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SaveMotionRectanglesResultsWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getMotionRectanglesVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionRectanglesVector")


def m_onMotionRectanglesImageComparisonResultsEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectanglesResultsEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call this "getMotionRectanglesVector_0" #[]) "add_1" #[l_motionRectanglesResultsEvent])
    let _ := (<- JR.call this "run_0" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryEventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onMotionRectanglesImageComparisonResultsEvent_1" #[l_allBinaryEventObject])
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        let mut l_motionRectanglesResultsEvent : JV := (<- JR.call (<- JR.call this "getMotionRectanglesVector_0" #[]) "get_1" #[(JV.int 0)])
        let mut l_motionRectangles : JV := (<- JR.call l_motionRectanglesResultsEvent "getMotionRectangles_0" #[])
        let _ := (<- JR.call (<- JR.new "MotionRectanglesImageInputOutput" #[]) "save_2" #[l_motionRectangles, (<- JR.call l_motionRectanglesResultsEvent "getFrame_0" #[])])
        let _ := (<- JR.call (<- JR.call this "getMotionRectanglesVector_0" #[]) "remove_1" #[l_motionRectangles])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "motionRectanglesVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "SaveMotionRectanglesResultsWorker",
    javaName := "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker",
    super := "Object",
    interfaces := #["MotionRectanglesResultsListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("running", (JV.bool false)), ("motionRectanglesVector", JV.null)],
    statics := #[],
    methods := #[
        ("getMotionRectanglesVector_0", #[], false, m_getMotionRectanglesVector_0), 
        ("onMotionRectanglesImageComparisonResultsEvent_1", #["MotionRectanglesResultsEvent"], false, m_onMotionRectanglesImageComparisonResultsEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SaveMotionRectanglesResultsWorker


