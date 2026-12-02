-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TestInputAutomationActionWorker

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_TestInputAutomationActionWorker" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processBetweenWorkers_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callStatic "Thread" "sleep_1" #[(JV.int 2000)])
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil_TestInputAutomationActionWorker") "putF_3" #[(<- JR.getField (<- JR.getInherited this "TestInputAutomationActionWorker" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "TestInputAutomationActionWorker" "commonStrings") "PROCESS")])
    let mut l_hashtable : JV := (<- JR.call (<- JR.callStatic "InputRobotFactory" "getInstance_0" #[]) "get_0" #[])
    let mut l_set : JV := (<- JR.call l_hashtable "keySet_0" #[])
    let mut l_inputTypeNameArray : JV := (<- JR.call l_set "toArray_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.alen l_inputTypeNameArray))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_inputTypeNameString : JV := (<- JR.aget l_inputTypeNameArray l_index)
            let mut l_robot : JV := (<- JR.call l_hashtable "get_1" #[l_inputTypeNameString])
            if JR.truth (<- JR.gt (<- JR.getField this "sleep") (JV.int 0)) then
                let _ := (<- JR.callStatic "Thread" "sleep_1" #[(<- JR.getField this "sleep")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sleep : JV := (JR.asI (JR.arg jargs 0))
    let mut l_inputAutomationActionInterface : JV := (JR.arg jargs 1)
    let mut l_imageComparatorConstraintsInterface : JV := (JR.arg jargs 2)
    let mut l_motionRectangleConstraintsInterface : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "AbstractInputAutomationWorker" this #[l_inputAutomationActionInterface]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil_TestInputAutomationActionWorker") "putF_3" #[(JV.str "BasicTestAttackWorder"), this, (<- JR.getField (<- JR.getInherited this "TestInputAutomationActionWorker" "commonStrings") "CONSTRUCTOR")])
    JR.setField this "sleep" (JR.asI l_sleep)
    pure this

initialize JR.registerClass {
    name := "TestInputAutomationActionWorker",
    javaName := "org.allbinary.input.automation.module.TestInputAutomationActionWorker",
    super := "AbstractInputAutomationWorker",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_TestInputAutomationActionWorker", JV.null), ("sleep", (JV.int 0))],
    statics := #[],
    methods := #[
        ("processBetweenWorkers_0", #[], false, m_processBetweenWorkers_0), 
        ("process_0", #[], false, m_process_0), 
        ("jinit_4", #["int", "InputAutomationActionInterface", "ImageComparatorConstraintsInterface", "MotionRectangleConstraintsInterface"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TestInputAutomationActionWorker


