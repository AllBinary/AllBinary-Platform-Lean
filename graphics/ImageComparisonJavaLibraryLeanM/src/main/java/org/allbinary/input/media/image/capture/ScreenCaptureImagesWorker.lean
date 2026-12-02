-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image.capture
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScreenCaptureImagesWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ScreenCaptureImagesWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_ScreenCaptureImagesWorker" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isRunning_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "running")


def m_setRunning_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_running : JV := (JR.arg jargs 0)
    JR.setField this "running" l_running
    pure JV.null


def m_setThread_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thread : JV := (JR.arg jargs 0)
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_ScreenCaptureImagesWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        repeat
            if !(JR.truth (<- JR.call this "isRunning_0" #[])) then break
            let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
            let mut l_bufferedImage : JV := (<- JR.aget (<- JR.call (<- JR.getField this "screenScavangerRobot") "getScreenAsBufferedImages_0" #[]) (JV.int 0))
            let mut l_frame : JV := (<- JR.new "Long" #[(<- JR.getStatic "ScreenCaptureImagesWorker" "index")])
            JR.setStatic "ScreenCaptureImagesWorker" "index" (JR.inc (<- JR.getStatic "ScreenCaptureImagesWorker" "index"))
            let _ := (<- JR.call (<- JR.callStatic "CapturedBufferedImagesCacheSingleton" "getInstance_0" #[]) "add_1" #[(<- JR.new "BufferedImageFrameCacheable" #[l_bufferedImage, l_frame])])
            let mut l_capturedImageEvent : JV := (<- JR.new "CapturedImageWorkerResultsEvent" #[this, l_frame, l_bufferedImage])
            let _ := (<- JR.callInherited this "ScreenCaptureImagesWorker" "fireEvent_1" #[l_capturedImageEvent])
            let _ := (<- JR.call (<- JR.getField this "logUtil_ScreenCaptureImagesWorker") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "RUN")])
            let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil_ScreenCaptureImagesWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_ScreenCaptureImagesWorker") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings_ScreenCaptureImagesWorker") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicEventHandler" this #[]
    let _ <- jfields this
    JR.setField this "screenScavangerRobot" (<- JR.new "ScreenScavangerRobot" #[])
    JR.setStatic "ScreenCaptureImagesWorker" "index" (JR.asJ (<- JR.callStatic "ProcessingFrameIndexFactory" "next_0" #[]))
    pure this

initialize JR.registerClass {
    name := "ScreenCaptureImagesWorker",
    javaName := "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker",
    super := "BasicEventHandler",
    interfaces := #["CaptureWorkerInterface"],
    isInterface := false,
    fields := #[("logUtil_ScreenCaptureImagesWorker", JV.null), ("commonStrings_ScreenCaptureImagesWorker", JV.null), ("running", (JV.bool false)), ("screenScavangerRobot", JV.null)],
    statics := #[("index", (JV.long 0))],
    methods := #[
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("setThread_1", #["Thread"], false, m_setThread_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScreenCaptureImagesWorker


