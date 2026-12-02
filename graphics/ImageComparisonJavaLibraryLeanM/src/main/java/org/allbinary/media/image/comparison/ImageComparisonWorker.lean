-- Generated Code Do Not Modify
-- package org.allbinary.media.image.comparison
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ImageComparisonWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_ImageComparisonWorker" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "bufferedImageVector" (<- JR.new "BasicArrayListD" #[])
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
    let mut l_capturedImageWorkerResultsEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "bufferedImageVector") "add_1" #[l_capturedImageWorkerResultsEvent])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "bufferedImageVector") "size_0" #[]) (JV.int 1)) then
        let _ := (<- JR.call this "run_0" #[])
        pure ()
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryEventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "onCaptureEvent_1" #[l_allBinaryEventObject])
    pure JV.null


def m_run_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        if JR.truth (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "isFrameAllowed_1" #[(<- JR.getField this "index2")]) then
            let mut l_capturedImageWorkerResultsEvent : JV := (<- JR.newArray "L" 1 #[(JV.int 2)])
            JR.aset l_capturedImageWorkerResultsEvent (JV.int 0) (<- JR.call (<- JR.getField this "bufferedImageVector") "get_1" #[(JV.int 0)])
            JR.aset l_capturedImageWorkerResultsEvent (JV.int 1) (<- JR.call (<- JR.getField this "bufferedImageVector") "get_1" #[(JV.int 1)])
            if JR.truth (<- JR.cand (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "isImageValid_1" #[(<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 0)) "getBufferedImage_0" #[])]) (do pure (<- JR.call (<- JR.getField this "imageComparatorConstraintsInterface") "isImageValid_1" #[(<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 1)) "getBufferedImage_0" #[])]))) then
                let mut l_imageComparisonResult : JV := (<- JR.call (<- JR.getField this "imageComparator") "compare_5" #[(<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 0)) "getBufferedImage_0" #[]), (<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 1)) "getBufferedImage_0" #[]), (<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 0)) "getFrame_0" #[]), (<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 1)) "getFrame_0" #[]), (JV.int 0)])
                let mut l_frame : JV := (<- JR.call (<- JR.aget l_capturedImageWorkerResultsEvent (JV.int 1)) "getFrame_0" #[])
                let mut l_imageComparisonResultFrameCacheable : JV := (<- JR.new "ImageComparisonResultFrameCacheable" #[l_imageComparisonResult, l_frame])
                let _ := (<- JR.call (<- JR.callStatic "ImageComparisonResultCacheSingleton" "getInstance_0" #[]) "add_1" #[l_imageComparisonResultFrameCacheable])
                let _ := (<- JR.callInherited this "ImageComparisonWorker" "fireEvent_1" #[(<- JR.new "ImageComparisonResultsEvent" #[this, l_imageComparisonResult])])
                let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonWorker") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Image Comparison Result: ")]) "append_1" #[(<- JR.call l_imageComparisonResult "toString_0" #[])]) "append_1" #[(JV.str " for frame: ")]) "appendlong_1" #[l_frame]) "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "RUN")])
                pure ()
            else
                let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonWorker") "putF_3" #[(JV.str "An Image Was Not Valid: Image Worker Event Processing terminated"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "RUN")])
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "bufferedImageVector") "remove_1" #[(JV.int 0)])
        JR.setField this "index2" (JR.inc (<- JR.getField this "index2"))
        let mut l_message : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Frame: ")]) "appendint_1" #[(<- JR.getField this "index2")]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED")]) "appendlong_1" #[(<- JR.call l_timeHelper "getElapsedTNT_0" #[])]) "toString_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonWorker") "putF_3" #[l_message, this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonWorker") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonWorker") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparatorConstraintsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicEventHandler" this #[]
    let _ <- jfields this
    JR.setField this "imageComparatorConstraintsInterface" l_imageComparatorConstraintsInterface
    JR.setField this "imageComparator" (<- JR.new "ImageComparator" #[l_imageComparatorConstraintsInterface])
    pure this

initialize JR.registerClass {
    name := "ImageComparisonWorker",
    javaName := "org.allbinary.media.image.comparison.ImageComparisonWorker",
    super := "BasicEventHandler",
    interfaces := #["CapturedImageWorkerResultsListener"],
    isInterface := false,
    fields := #[("logUtil_ImageComparisonWorker", JV.null), ("commonStrings_ImageComparisonWorker", JV.null), ("bufferedImageVector", JV.null), ("imageComparatorConstraintsInterface", JV.null), ("imageComparator", JV.null), ("running", (JV.bool false)), ("index2", (JV.int 0))],
    statics := #[],
    methods := #[
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("onCaptureEvent_1", #["CapturedImageWorkerResultsEvent"], false, m_onCaptureEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["ImageComparatorConstraintsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonWorker


