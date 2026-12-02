-- Generated Code Do Not Modify
-- package org.allbinary.logic.control.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkFlowWrapper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWorkFlowObject_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "anyType")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "getName"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Reflection Exception")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getName()"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[l_error])
        else
            throw jex0
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "getStoreName"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Reflection Exception")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getStoreName()"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[l_error])
        else
            throw jex1
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.getField this "anyType") "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getField this "commonStrings") "PROCESS"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.getField this "anyType"), JV.null])
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Reflection Exception")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[l_error])
        else
            throw jex2
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "anyType" l_anyType
    pure this

initialize JR.registerClass {
    name := "WorkFlowWrapper",
    javaName := "org.allbinary.logic.control.workflow.WorkFlowWrapper",
    super := "Object",
    interfaces := #["WorkFlowInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("anyType", JV.null)],
    statics := #[],
    methods := #[
        ("getWorkFlowObject_0", #[], false, m_getWorkFlowObject_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("process_0", #[], false, m_process_0), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkFlowWrapper


