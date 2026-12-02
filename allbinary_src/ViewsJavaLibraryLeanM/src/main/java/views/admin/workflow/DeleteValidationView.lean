-- Generated Code Do Not Modify
-- package views.admin.workflow
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DeleteValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_DeleteValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.eq (<- JR.getField this "workFlowName") JV.null) then
            return (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "WorkFlowEntityFactory" "getInstance_0" #[]) "create2_0" #[]) "get_2" #[(<- JR.getField this "workFlowName"), (<- JR.call (<- JR.callInherited this "DeleteValidationView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])]) JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DeleteValidationView") "putF_3" #[(JV.str "WorkFlow does not exist."), this, (<- JR.getField (<- JR.getInherited this "DeleteValidationView" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DeleteValidationView") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "DeleteValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.eq (<- JR.getField this "workFlowName") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "WorkFlow name is invalid<br />")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "WorkFlowEntityFactory" "getInstance_0" #[]) "create2_0" #[]) "get_2" #[(<- JR.getField this "workFlowName"), (<- JR.call (<- JR.callInherited this "DeleteValidationView" "getWeblisketSession_0" #[]) "getStoreName_0" #[])]) JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DeleteValidationView") "putF_3" #[(JV.str "WorkFlow does not exist."), this, (JV.str "validationInfo()")])
                pure ()
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "WorkFlow does not exist<br />")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_DeleteValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "WorkFlowView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "WorkFlowView" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "workFlowName" (<- JR.call (<- JR.call (<- JR.callInherited this "DeleteValidationView" "getPageContext_0" #[]) "getRequest_0" #[]) "getParameter_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_DeleteValidationView") "putF_3" #[(<- JR.concat (JV.str "Name: ") (<- JR.getField this "workFlowName")), this, (<- JR.getField (<- JR.getInherited this "DeleteValidationView" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "DeleteValidationView",
    javaName := "views.admin.workflow.DeleteValidationView",
    super := "WorkFlowView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_DeleteValidationView", JV.null), ("workFlowName", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DeleteValidationView


