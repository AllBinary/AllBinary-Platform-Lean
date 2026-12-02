-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image.capture
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SaveCapturedImageWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_SaveCapturedImageWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_SaveCapturedImageWorker" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "capturedImageWorkerResultsEventVector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_onCaptureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_capturedImageEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "capturedImageWorkerResultsEventVector") "add_1" #[l_capturedImageEvent])
    let _ := (<- JR.call this "run_0" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryEventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onCaptureEvent_1" #[l_allBinaryEventObject])
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_SaveCapturedImageWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        let mut l_capturedImageWorkerResultsEvent : JV := ((<- JR.call (<- JR.getField this "capturedImageWorkerResultsEventVector") "get_1" #[(JV.int 0)]))
        let mut l_screenBufferedImage : JV := (<- JR.call l_capturedImageWorkerResultsEvent "getBufferedImage_0" #[])
        let _ := (<- JR.call (<- JR.new "CapturedImageInputOutput" #[]) "save_2" #[l_screenBufferedImage, (<- JR.call l_capturedImageWorkerResultsEvent "getFrame_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "capturedImageWorkerResultsEventVector") "remove_1" #[l_capturedImageWorkerResultsEvent])
        let _ := (<- JR.call (<- JR.getField this "logUtil_SaveCapturedImageWorker") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "logUtil_SaveCapturedImageWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_SaveCapturedImageWorker") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings_SaveCapturedImageWorker") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicEventHandler" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SaveCapturedImageWorker",
    javaName := "org.allbinary.input.media.image.capture.SaveCapturedImageWorker",
    super := "BasicEventHandler",
    interfaces := #["CapturedImageWorkerResultsListener"],
    isInterface := false,
    fields := #[("logUtil_SaveCapturedImageWorker", JV.null), ("commonStrings_SaveCapturedImageWorker", JV.null), ("running", (JV.bool false)), ("capturedImageWorkerResultsEventVector", JV.null)],
    statics := #[],
    methods := #[
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("onCaptureEvent_1", #["CapturedImageWorkerResultsEvent"], false, m_onCaptureEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SaveCapturedImageWorker


