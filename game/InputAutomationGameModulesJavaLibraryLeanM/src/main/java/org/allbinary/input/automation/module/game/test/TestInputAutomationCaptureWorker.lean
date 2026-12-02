-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game.test
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestInputAutomationCaptureWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TestInputAutomationCaptureWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "MESSAGE" (JV.str "GenericInputAutomationCaptureWorker")
    JR.setField this "PROCESS_DATA_WORKER_RESULTS" (JV.str "processDataWorkerResults")
    JR.setField this "IMAGE_AVAILABLE_SO_PROCESSING" (JV.str "Image Available so processing")
    JR.setField this "IMAGE_NOT_AVAILABLE" (JV.str "Image Not Available")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processDataWorkerResults_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_cacheInterface : JV := (<- JR.callStatic "CapturedBufferedImagesCacheSingleton" "getInstance_0" #[])
    if JR.truth (<- JR.gt (<- JR.call (<- JR.call l_cacheInterface "keySet_0" #[]) "size_0" #[]) (JV.int 0)) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_TestInputAutomationCaptureWorker") "putF_3" #[(<- JR.getField this "IMAGE_AVAILABLE_SO_PROCESSING"), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
        let mut l_anyType : JV := (<- JR.aget (<- JR.call (<- JR.call l_cacheInterface "keySet_0" #[]) "toArray_0" #[]) (JV.int 0))
        let mut l_hashMap : JV := (<- JR.call (<- JR.call this "getGenericProfileActions_0" #[]) "getHashMap_0" #[])
        let mut l_set : JV := (<- JR.call l_hashMap "keySet_0" #[])
        let mut l_actionNameArray : JV := (<- JR.call l_set "toArray_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_actionNameArray))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_actionNameString : JV := (<- JR.aget l_actionNameArray l_index)
                let mut l_genericProfileAction : JV := (<- JR.call l_hashMap "get_1" #[l_actionNameString])
                let mut l_genericProfileActionScript : JV := (<- JR.call l_genericProfileAction "getGenericProfileActionScript_0" #[])
                let mut l_vector : JV := (<- JR.call l_genericProfileActionScript "getProfileActionConditionInterfaceVector_0" #[])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call l_cacheInterface "get_1" #[l_anyType])
        pure ()
    else
        let _ := (<- JR.call (<- JR.getField this "logUtil_TestInputAutomationCaptureWorker") "putF_3" #[(<- JR.getField this "IMAGE_NOT_AVAILABLE"), this, (<- JR.getField this "PROCESS_DATA_WORKER_RESULTS")])
        pure ()
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_TestInputAutomationCaptureWorker") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TestInputAutomationCaptureWorker" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TestInputAutomationCaptureWorker" "commonStrings") "PROCESS")])
    let _ := (<- JR.callInherited this "TestInputAutomationCaptureWorker" "startDataWorkers_0" #[])
    let _ := (<- JR.call this "processDataWorkerResults_0" #[])
    pure JV.null


def m_getGenericProfileActions_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "genericProfileActions")


def m_setGenericProfileActions_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_genericProfileActions : JV := (JR.arg jargs 0)
    JR.setField this "genericProfileActions" l_genericProfileActions
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inputAutomationActionInterface : JV := (JR.arg jargs 0)
    let mut l_genericProfileActions : JV := (JR.arg jargs 1)
    let mut l_imageComparatorConstraintsInterface : JV := (JR.arg jargs 2)
    let mut l_motionRectangleConstraintsInterface : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "AbstractInputAutomationWorker" this #[l_inputAutomationActionInterface]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_TestInputAutomationCaptureWorker") "putF_3" #[(<- JR.getField this "MESSAGE"), this, (<- JR.getField (<- JR.getInherited this "TestInputAutomationCaptureWorker" "commonStrings") "CONSTRUCTOR")])
    let _ := (<- JR.call this "setGenericProfileActions_1" #[l_genericProfileActions])
    pure this

initialize JR.registerClass {
    name := "TestInputAutomationCaptureWorker",
    javaName := "org.allbinary.input.automation.module.game.test.TestInputAutomationCaptureWorker",
    super := "AbstractInputAutomationWorker",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TestInputAutomationCaptureWorker", JV.null), ("genericProfileActions", JV.null), ("MESSAGE", JV.null), ("PROCESS_DATA_WORKER_RESULTS", JV.null), ("IMAGE_AVAILABLE_SO_PROCESSING", JV.null), ("IMAGE_NOT_AVAILABLE", JV.null)],
    statics := #[],
    methods := #[
        ("processDataWorkerResults_0", #[], false, m_processDataWorkerResults_0), 
        ("process_0", #[], false, m_process_0), 
        ("getGenericProfileActions_0", #[], false, m_getGenericProfileActions_0), 
        ("setGenericProfileActions_1", #["GenericProfileActions"], false, m_setGenericProfileActions_1), 
        ("jinit_4", #["InputAutomationActionInterface", "GenericProfileActions", "ImageComparatorConstraintsInterface", "MotionRectangleConstraintsInterface"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestInputAutomationCaptureWorker


