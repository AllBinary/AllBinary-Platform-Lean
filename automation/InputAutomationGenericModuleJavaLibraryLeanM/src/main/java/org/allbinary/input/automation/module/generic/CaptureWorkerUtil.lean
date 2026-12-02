-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CaptureWorkerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processProfileActionConditions_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField l_commonStrings "START"), (JV.str "CaptureWorkerUtil"), (JV.str "processProfileActionConditions")])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_profileActionConditionInterface : JV := (<- JR.call l_vector "get_1" #[l_index])
            if JR.truth (<- JR.call l_profileActionConditionInterface "shouldProcess_1" #[l_frame]) then
                let _ := (<- JR.call l_profileActionConditionInterface "process_1" #[l_frame])
                pure ()
            else
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CaptureWorkerUtil",
    javaName := "org.allbinary.input.automation.module.generic.CaptureWorkerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("processProfileActionConditions_2", #["BasicArrayList", "Long"], true, m_processProfileActionConditions_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CaptureWorkerUtil


