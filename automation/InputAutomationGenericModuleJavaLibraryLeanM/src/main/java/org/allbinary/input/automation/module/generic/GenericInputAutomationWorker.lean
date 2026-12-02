-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericInputAutomationWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_GenericInputAutomationWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "PROCESS_DATA_WORKER_RESULTS" (JV.str "processDataWorkerResults")
    JR.setField this "lastFrame" (<- JR.new "Long" #[(JV.int (-1))])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processDataWorkerResults_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GenericInputAutomationWorker" "commonStrings") "START"), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
    let _ := (<- JR.callInherited this "GenericInputAutomationWorker" "waitForDataWorkers_0" #[])
    let mut l_cacheInterface : JV := (<- JR.callStatic "CapturedBufferedImagesCacheSingleton" "getInstance_0" #[])
    let mut l_keyArray : JV := (<- JR.call (<- JR.call l_cacheInterface "keySet_0" #[]) "toArray_0" #[])
    if JR.truth (<- JR.gt (<- JR.alen l_keyArray) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(JV.str "Image Available"), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
        let _ := (<- JR.call this "setFrame_1" #[(<- JR.aget l_keyArray (<- JR.sub (<- JR.alen l_keyArray) (JV.int 1)))])
        if JR.truth (<- JR.gt (<- JR.call this "getFrame_0" #[]) (<- JR.getField this "lastFrame")) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.concat (JV.str "Processing new frame: ") (<- JR.call this "getFrame_0" #[])), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
            let mut l_hashMap : JV := (<- JR.call (<- JR.call (<- JR.call this "getGenericProfile_0" #[]) "getGenericProfileActions_0" #[]) "getHashMap_0" #[])
            let mut l_set : JV := (<- JR.call l_hashMap "keySet_0" #[])
            let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.concat (<- JR.concat (JV.str "Processing ") (<- JR.call l_set "size_0" #[])) (JV.str "Actions")), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
            let mut l_actionNameArray : JV := (<- JR.call l_set "toArray_0" #[])
            let mut l_size : JV := (JR.asI (<- JR.alen l_actionNameArray))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_actionNameString : JV := (<- JR.aget l_actionNameArray l_index)
                    let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.concat (JV.str "Processing Action: ") l_actionNameString), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
                    let mut l_genericProfileAction : JV := (<- JR.call l_hashMap "get_1" #[l_actionNameString])
                    let mut l_genericProfileActionScript : JV := (<- JR.call l_genericProfileAction "getGenericProfileActionScript_0" #[])
                    let mut l_vector : JV := (<- JR.call l_genericProfileActionScript "getProfileActionConditionInterfaceVector_0" #[])
                    let _ := (<- JR.callStatic "CaptureWorkerUtil" "processProfileActionConditions_2" #[l_vector, (<- JR.call this "getFrame_0" #[])])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            JR.setField this "lastFrame" (<- JR.call this "getFrame_0" #[])
            pure ()
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(JV.str "Image Not Available"), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
        pure ()
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GenericInputAutomationWorker" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "GenericInputAutomationWorker" "commonStrings") "PROCESS")])
    let _ := (<- JR.callInherited this "GenericInputAutomationWorker" "startDataWorkers_0" #[])
    let _ := (<- JR.call this "processDataWorkerResults_0" #[])
    pure JV.null


def m_getGenericProfile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfile")


def m_setGenericProfile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfile : JV := (JR.arg jargs 0)
    JR.setField this "genericProfile" l_genericProfile
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    JR.setField this "frame" l_frame
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationActionInterface : JV := (JR.arg jargs 0)
    let mut l_genericProfile : JV := (JR.arg jargs 1)
    let mut l_motionRectangleConstraintsInterface : JV := (JR.arg jargs 2)
    let mut l_imageComparatorConstraintsInterface : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "AbstractInputAutomationWorker" this #[l_inputAutomationActionInterface]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GenericInputAutomationWorker" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "GenericInputAutomationWorker" "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.callInherited this "GenericInputAutomationWorker" "setCaptureWorker_1" #[(<- JR.callStatic "GenericProfileCaptureWorkerFactory" "getInstance_1" #[l_genericProfile])])
    let _ := (<- JR.callInherited this "GenericInputAutomationWorker" "setInputAutomationActionInterface_1" #[l_inputAutomationActionInterface])
    let _ := (<- JR.callInherited this "GenericInputAutomationWorker" "setImageComparisonWorker_1" #[(<- JR.new "ImageComparisonWorker" #[l_imageComparatorConstraintsInterface])])
    let _ := (<- JR.callInherited this "GenericInputAutomationWorker" "setMotionRectanglesWorker_1" #[(<- JR.new "MotionRectanglesWorker" #[l_motionRectangleConstraintsInterface])])
    let _ := (<- JR.call this "setGenericProfile_1" #[l_genericProfile])
    let mut l_vector : JV := (<- JR.call (<- JR.call this "getGenericProfile_0" #[]) "getGenericProfileDataWorkerTypeVector_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_genericProfileDataWorkerType : JV := (<- JR.call l_vector "get_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "logUtil_GenericInputAutomationWorker") "putF_3" #[(<- JR.concat (JV.str "Adding Listener: ") l_genericProfileDataWorkerType), this, (<- JR.getField (<- JR.getInherited this "GenericInputAutomationWorker" "commonStrings") "CONSTRUCTOR")])
            if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "COMPARISON")) then
                let _ := (<- JR.call (<- JR.callInherited this "GenericInputAutomationWorker" "getCaptureWorker_0" #[]) "addListenerInterface_1" #[(<- JR.callInherited this "GenericInputAutomationWorker" "getImageComparisonWorker_0" #[])])
                pure ()
            else
                if JR.truth (<- JR.eq l_genericProfileDataWorkerType (<- JR.getStatic "GenericProfileDataWorkerType" "MOTION")) then
                    let _ := (<- JR.call (<- JR.callInherited this "GenericInputAutomationWorker" "getImageComparisonWorker_0" #[]) "addListenerInterface_1" #[(<- JR.callInherited this "GenericInputAutomationWorker" "getMotionRectanglesWorker_0" #[])])
                    pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GenericInputAutomationWorker",
    javaName := "org.allbinary.input.automation.module.generic.GenericInputAutomationWorker",
    super := "AbstractInputAutomationWorker",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_GenericInputAutomationWorker", JV.null), ("PROCESS_DATA_WORKER_RESULTS", JV.null), ("lastFrame", JV.null), ("frame", JV.null), ("genericProfile", JV.null)],
    statics := #[],
    methods := #[
        ("processDataWorkerResults_0", #[], false, m_processDataWorkerResults_0), 
        ("process_0", #[], false, m_process_0), 
        ("getGenericProfile_0", #[], false, m_getGenericProfile_0), 
        ("setGenericProfile_1", #["GenericProfile"], false, m_setGenericProfile_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("setFrame_1", #["Long"], false, m_setFrame_1), 
        ("jinit_4", #["InputAutomationActionInterface", "GenericProfile", "MotionRectangleConstraintsInterface", "ImageComparatorConstraintsInterface"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericInputAutomationWorker


