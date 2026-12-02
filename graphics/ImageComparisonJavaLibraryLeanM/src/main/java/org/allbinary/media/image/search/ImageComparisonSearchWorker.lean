-- Generated Code Do Not Modify
-- package org.allbinary.media.image.search
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageComparisonSearchWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ImageComparisonSearchWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_ImageComparisonSearchWorker" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onImageComparisonResultsEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageComparisonResultsEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "add_1" #[(<- JR.call l_imageComparisonResultsEvent "getImageComparisonResult_0" #[])])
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
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonSearchWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool true)])
        let mut l_timeHelper : JV := (<- JR.new "TimeDelayHelper" #[(JV.int 1000)])
        let _ := (<- JR.call l_timeHelper "setStartTimeTNT_0" #[])
        let mut l_imageComparisonInfo : JV := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "get_1" #[(JV.int 0)])
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonSearchWorker") "putF_3" #[(<- JR.call l_imageComparisonInfo "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "RUN")])
        let mut l_latestBufferedImage : JV := (<- JR.aget (<- JR.call l_imageComparisonInfo "getBufferedImages_0" #[]) (JV.int 1))
        let _ := (<- JR.call (<- JR.getField this "imageComparisonInfoVector") "remove_1" #[l_imageComparisonInfo])
        JR.setField this "index" (JR.inc (<- JR.getField this "index"))
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonSearchWorker") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "ELAPSED") (<- JR.call l_timeHelper "getElapsedTNT_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "RUN")])
        let _ := (<- JR.call this "setRunning_1" #[(JV.bool false)])
        let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonSearchWorker") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "RUN")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_ImageComparisonSearchWorker") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings_ImageComparisonSearchWorker") "RUN"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_imageSearchConstraintsInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BasicEventHandler" this #[]
    let _ <- jfields this
    JR.setField this "imageComparisonInfoVector" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "imageSearchConstraintsInterface" l_imageSearchConstraintsInterface
    pure this

initialize JR.registerClass {
    name := "ImageComparisonSearchWorker",
    javaName := "org.allbinary.media.image.search.ImageComparisonSearchWorker",
    super := "BasicEventHandler",
    interfaces := #["ImageComparisonResultsListener"],
    isInterface := false,
    fields := #[("logUtil_ImageComparisonSearchWorker", JV.null), ("commonStrings_ImageComparisonSearchWorker", JV.null), ("imageComparisonInfoVector", JV.null), ("index", (JV.long 0)), ("running", (JV.bool false)), ("imageSearchConstraintsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("onImageComparisonResultsEvent_1", #["ImageComparisonResultsEvent"], false, m_onImageComparisonResultsEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("isRunning_0", #[], false, m_isRunning_0), 
        ("setRunning_1", #["boolean"], false, m_setRunning_1), 
        ("run_0", #[], false, m_run_0), 
        ("jinit_1", #["ImageComparisonSearchConstraintsInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageComparisonSearchWorker


