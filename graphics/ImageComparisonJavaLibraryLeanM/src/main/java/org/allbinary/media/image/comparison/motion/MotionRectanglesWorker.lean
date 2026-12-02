-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MotionRectanglesWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_MotionRectanglesWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_MotionRectanglesWorker" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "imageComparisonInfoVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onImageComparisonResultsEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResultsEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "add_1" #[l_imageComparisonResultsEvent])
    let _ := (<- JR.call this "run_0" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryEventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onImageComparisonResultsEvent_1" #[l_allBinaryEventObject])
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_MotionRectanglesWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        let mut l_imageComparisonResultsEvent : JV := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "get_1" #[(JV.int 0)])
        let mut l_imageComparisonInfo : JV := (<- JR.call l_imageComparisonResultsEvent "getImageComparisonResult_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil_MotionRectanglesWorker") "putF_3" #[(<- JR.call l_imageComparisonInfo "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "RUN")])
        let mut l_allMotionRectangles : JV := (<- JR.new "AllMotionRectangles" #[l_imageComparisonInfo])
        let _ := (<- JR.call (<- JR.callStatic "AllMotionRectanglesResultsCacheSingleton" "getInstance_0" #[]) "add_1" #[(<- JR.new "MotionRectanglesResultsFrameCacheable" #[l_allMotionRectangles, (<- JR.call l_imageComparisonInfo "getFrameTwo_0" #[])])])
        let mut l_consolidatedMotionRectangles : JV := (<- JR.new "ConsolidateMotionRectangles" #[l_allMotionRectangles])
        let _ := (<- JR.call (<- JR.callStatic "ConsolidatedMotionRectanglesResultsCacheSingleton" "getInstance_0" #[]) "add_1" #[(<- JR.new "MotionRectanglesResultsFrameCacheable" #[l_consolidatedMotionRectangles, (<- JR.call l_imageComparisonInfo "getFrameTwo_0" #[])])])
        let mut l_constrainedMotionRectangles : JV := (<- JR.new "ConstrainedMotionRectangles" #[(<- JR.getField this "motionRectangleConstraintsInterface"), l_consolidatedMotionRectangles])
        let _ := (<- JR.call l_constrainedMotionRectangles "applyMotionRectangleConstraints_1" #[l_consolidatedMotionRectangles])
        let _ := (<- JR.call (<- JR.callStatic "ConstrainedMotionRectanglesResultsCacheSingleton" "getInstance_0" #[]) "add_1" #[(<- JR.new "MotionRectanglesResultsFrameCacheable" #[l_constrainedMotionRectangles, (<- JR.call l_imageComparisonInfo "getFrameTwo_0" #[])])])
        let _ := (<- JR.callInherited this "MotionRectanglesWorker" "fireEvent_1" #[(<- JR.new "MotionRectanglesResultsEvent" #[this, (<- JR.call l_imageComparisonInfo "getFrameTwo_0" #[]), l_constrainedMotionRectangles])])
        let _ := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "remove_1" #[l_imageComparisonResultsEvent])
        JR.setField this "index" (JR.inc (<- JR.getField this "index"))
        let _ := (<- JR.call (<- JR.getField this "logUtil_MotionRectanglesWorker") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "logUtil_MotionRectanglesWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_MotionRectanglesWorker") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings_MotionRectanglesWorker") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectangleConstraintsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicEventHandler" this #[]
    let _ <- jfields this
    JR.setField this "motionRectangleConstraintsInterface" l_motionRectangleConstraintsInterface
    pure this

initialize JR.registerClass {
    name := "MotionRectanglesWorker",
    javaName := "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker",
    super := "BasicEventHandler",
    interfaces := #["ImageComparisonResultsListener"],
    isInterface := false,
    fields := #[("logUtil_MotionRectanglesWorker", JV.null), ("commonStrings_MotionRectanglesWorker", JV.null), ("imageComparisonInfoVector", JV.null), ("motionRectangleConstraintsInterface", JV.null), ("index", (JV.long 0)), ("running", (JV.bool false))],
    statics := #[],
    methods := #[
        ("onImageComparisonResultsEvent_1", #["ImageComparisonResultsEvent"], false, m_onImageComparisonResultsEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["MotionRectangleConstraintsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MotionRectanglesWorker


