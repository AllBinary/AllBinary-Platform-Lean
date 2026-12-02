-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SaveImageComparisonWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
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
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        let mut l_imageComparisonResultsEvent : JV := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "get_1" #[(JV.int 0)])
        let mut l_imageComparisonInfo : JV := (<- JR.call l_imageComparisonResultsEvent "getImageComparisonResult_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_imageComparisonInfo "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call (<- JR.new "ComparisonImageInputOutput" #[]) "save_2" #[l_imageComparisonInfo, (<- JR.call l_imageComparisonInfo "getFrameTwo_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "remove_1" #[l_imageComparisonInfo])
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
    pure this

initialize JR.registerClass {
    name := "SaveImageComparisonWorker",
    javaName := "org.allbinary.media.image.comparison.SaveImageComparisonWorker",
    super := "Object",
    interfaces := #["ImageComparisonResultsListener"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("running", (JV.bool false)), ("imageComparisonInfoVector", JV.null)],
    statics := #[],
    methods := #[
        ("onImageComparisonResultsEvent_1", #["ImageComparisonResultsEvent"], false, m_onImageComparisonResultsEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SaveImageComparisonWorker


