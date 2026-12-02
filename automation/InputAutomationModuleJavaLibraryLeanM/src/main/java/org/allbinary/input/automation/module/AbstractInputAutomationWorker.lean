-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbstractInputAutomationWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setThread_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thread : JV := (JR.arg jargs 0)
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_isAnyDataWorkerRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.getField this "captureThread") JV.null) (do pure ((<- JR.cor (<- JR.cor (<- JR.cor (<- JR.call (<- JR.getField this "captureThread") "isAlive_0" #[]) (do pure (<- JR.call (<- JR.call this "getCaptureWorker_0" #[]) "isRunning_0" #[]))) (do pure (<- JR.call (<- JR.call this "getMotionRectanglesWorker_0" #[]) "isRunning_0" #[]))) (do pure (<- JR.call (<- JR.call this "getImageComparisonWorker_0" #[]) "isRunning_0" #[])))))) then
        return (JV.bool true)
    return (JV.bool false)


def m_startDataWorkers_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call this "isAnyDataWorkerRunning_0" #[])) then
        JR.setField this "captureThread" (<- JR.new "Thread" #[(<- JR.call this "getCaptureWorker_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Starting CaptureWorkers - Need more images - Thread State: ") (<- JR.call (<- JR.call (<- JR.getField this "captureThread") "getState_0" #[]) "toString_0" #[])), this, (JV.str "startCaptureWorkers")])
        let _ := (<- JR.call (<- JR.getField this "captureThread") "start_0" #[])
        pure ()
    pure JV.null


def m_waitForDataWorkers_0 (this : JV) (jargs : Array JV) : JM JV := do
    repeat
        if !(JR.truth (<- JR.call this "isAnyDataWorkerRunning_0" #[])) then break
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Waiting"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 250)])
        pure ()
    pure JV.null


def m_stopDataWorkers_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.call this "getCaptureWorker_0" #[]) "setRunning_1" #[(JV.bool false)])
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        repeat
            if !(JR.truth (<- JR.call this "isRunning_0" #[])) then break
            let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
            let _ := (<- JR.call this "process_0" #[])
            JR.setField this "index" (JR.inc (<- JR.getField this "index"))
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])) (JV.str " Index: ")) (<- JR.getField this "index")), this, (<- JR.getField (<- JR.getField this "commonStrings") "RUN")])
            pure ()
        let _ := (<- JR.call this "stopDataWorkers_0" #[])
        let _ := (<- JR.call this "waitForDataWorkers_0" #[])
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


def m_getInputAutomationActionInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "inputAutomationActionInterface")


def m_setInputAutomationActionInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationActionInterface : JV := (JR.arg jargs 0)
    JR.setField this "inputAutomationActionInterface" l_inputAutomationActionInterface
    pure JV.null


def m_getCaptureWorker_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "captureWorkerInterface")


def m_setCaptureWorker_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_captureWorkerInterface : JV := (JR.arg jargs 0)
    JR.setField this "captureWorkerInterface" l_captureWorkerInterface
    pure JV.null


def m_getImageComparisonWorker_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "imageComparisonWorker")


def m_setImageComparisonWorker_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonWorker : JV := (JR.arg jargs 0)
    JR.setField this "imageComparisonWorker" l_imageComparisonWorker
    pure JV.null


def m_getMotionRectanglesWorker_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "motionRectanglesWorker")


def m_setMotionRectanglesWorker_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionRectanglesWorker : JV := (JR.arg jargs 0)
    JR.setField this "motionRectanglesWorker" l_motionRectanglesWorker
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationActionInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbstractInputAutomationWorker",
    javaName := "org.allbinary.input.automation.module.AbstractInputAutomationWorker",
    super := "Object",
    interfaces := #["RunnableInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("index", (JV.long 0)), ("running", (JV.bool false)), ("inputAutomationActionInterface", JV.null), ("captureWorkerInterface", JV.null), ("imageComparisonWorker", JV.null), ("motionRectanglesWorker", JV.null), ("captureThread", JV.null)],
    statics := #[],
    methods := #[
        ("setThread_1", #["Thread"], false, m_setThread_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("isAnyDataWorkerRunning_0", #[], false, m_isAnyDataWorkerRunning_0), 
        ("startDataWorkers_0", #[], false, m_startDataWorkers_0), 
        ("waitForDataWorkers_0", #[], false, m_waitForDataWorkers_0), 
        ("stopDataWorkers_0", #[], false, m_stopDataWorkers_0), 
        ("process_0", #[], false, m_process_0), 
        ("run_0", #[], false, m_run_0), 
        ("getInputAutomationActionInterface_0", #[], false, m_getInputAutomationActionInterface_0), 
        ("setInputAutomationActionInterface_1", #["InputAutomationActionInterface"], false, m_setInputAutomationActionInterface_1), 
        ("getCaptureWorker_0", #[], false, m_getCaptureWorker_0), 
        ("setCaptureWorker_1", #["CaptureWorkerInterface"], false, m_setCaptureWorker_1), 
        ("getImageComparisonWorker_0", #[], false, m_getImageComparisonWorker_0), 
        ("setImageComparisonWorker_1", #["ImageComparisonWorker"], false, m_setImageComparisonWorker_1), 
        ("getMotionRectanglesWorker_0", #[], false, m_getMotionRectanglesWorker_0), 
        ("setMotionRectanglesWorker_1", #["MotionRectanglesWorker"], false, m_setMotionRectanglesWorker_1), 
        ("jinit_1", #["InputAutomationActionInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbstractInputAutomationWorker


