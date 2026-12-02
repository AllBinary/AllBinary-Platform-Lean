-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreWorkFlowWrapper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreWorkFlowWrapper" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "StoreWorkFlowWrapper" "getWorkFlowObject_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "getStoreName"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "StoreWorkFlowWrapper" "getWorkFlowObject_0" #[]), JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Reflection Exception")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreWorkFlowWrapper") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "getStoreName()"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[l_error])
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "WorkFlowWrapper" this #[l_anyType]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreWorkFlowWrapper",
    javaName := "org.allbinary.logic.control.workflow.StoreWorkFlowWrapper",
    super := "WorkFlowWrapper",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_StoreWorkFlowWrapper", JV.null)],
    statics := #[],
    methods := #[
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreWorkFlowWrapper


