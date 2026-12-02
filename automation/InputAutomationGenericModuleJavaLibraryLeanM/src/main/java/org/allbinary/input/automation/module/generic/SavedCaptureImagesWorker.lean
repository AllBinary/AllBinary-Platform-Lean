-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SavedCaptureImagesWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_SavedCaptureImagesWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_SavedCaptureImagesWorker" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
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


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_SavedCaptureImagesWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        repeat
            if !(JR.truth (<- JR.call this "isRunning_0" #[])) then break
            let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
            let mut l_frame : JV := (<- JR.new "Long" #[(<- JR.getStatic "SavedCaptureImagesWorker" "index")])
            let mut l_filePathStringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.call (<- JR.getField this "savedCaptureGenericProfileDataWorkerType") "getPath_0" #[])])
            let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.callStatic "LongUtil" "fillIn_1" #[(<- JR.call l_frame "toString_0" #[])])])
            let _ := (<- JR.call l_filePathStringBuffer "append_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "MediaDataFactory" "getInstance_0" #[]) "JPG") "getExtension_0" #[])])
            let mut l_filePath : JV := (<- JR.call l_filePathStringBuffer "toString_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil_SavedCaptureImagesWorker") "putF_3" #[(<- JR.concat (JV.str "Loading Image File Path: ") l_filePath), this, (<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "RUN")])
            let mut l_file : JV := (<- JR.new "File" #[l_filePath])
            if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                let mut l_bufferedImage : JV := (<- JR.callStatic "ImageIO" "read_1" #[l_file])
                JR.setStatic "SavedCaptureImagesWorker" "index" (JR.inc (<- JR.getStatic "SavedCaptureImagesWorker" "index"))
                let _ := (<- JR.call (<- JR.callStatic "CapturedBufferedImagesCacheSingleton" "getInstance_0" #[]) "add_1" #[(<- JR.new "BufferedImageFrameCacheable" #[l_bufferedImage, l_frame])])
                let mut l_capturedImageEvent : JV := (<- JR.new "CapturedImageWorkerResultsEvent" #[this, l_frame, l_bufferedImage])
                let _ := (<- JR.callInherited this "SavedCaptureImagesWorker" "fireEvent_1" #[l_capturedImageEvent])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "logUtil_SavedCaptureImagesWorker") "putF_3" #[(<- JR.concat (JV.str "Could Not Load File: ") l_filePath), this, (<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "RUN")])
                pure ()
            let _ := (<- JR.call (<- JR.getField this "logUtil_SavedCaptureImagesWorker") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "RUN")])
            let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil_SavedCaptureImagesWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_SavedCaptureImagesWorker") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings_SavedCaptureImagesWorker") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_savedCaptureGenericProfileDataWorkerType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicEventHandler" this #[]
    let _ <- jfields this
    JR.setField this "savedCaptureGenericProfileDataWorkerType" l_savedCaptureGenericProfileDataWorkerType
    JR.setField this "screenScavangerRobot" (<- JR.new "ScreenScavangerRobot" #[])
    JR.setStatic "SavedCaptureImagesWorker" "index" (JR.asJ (<- JR.callStatic "ProcessingFrameIndexFactory" "next_0" #[]))
    pure this

initialize JR.registerClass {
    name := "SavedCaptureImagesWorker",
    javaName := "org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker",
    super := "BasicEventHandler",
    interfaces := #["CaptureWorkerInterface"],
    isInterface := false,
    fields := #[("logUtil_SavedCaptureImagesWorker", JV.null), ("commonStrings_SavedCaptureImagesWorker", JV.null), ("running", (JV.bool false)), ("screenScavangerRobot", JV.null), ("savedCaptureGenericProfileDataWorkerType", JV.null)],
    statics := #[("index", (JV.long 0))],
    methods := #[
        ("setThread_1", #["Thread"], false, m_setThread_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["SavedCaptureGenericProfileDataWorkerType"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SavedCaptureImagesWorker


