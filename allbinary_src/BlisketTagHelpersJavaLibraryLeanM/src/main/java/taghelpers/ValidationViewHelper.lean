-- Generated Code Do Not Modify
-- package taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ValidationViewHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ValidationViewHelper" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationViewHelper") "putF_3" #[(JV.str "Started"), this, (<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "IS_VALID")])
            pure ()
        return (<- JR.call (<- JR.getField this "viewInterface") "isValid_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationViewHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call (<- JR.getField this "viewInterface") "validationInfo_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationViewHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "EXCEPTION"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Unknown Validation Error")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.call (<- JR.getField this "viewInterface") "toValidationInfoDoc_0" #[])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationViewHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "EXCEPTION"), this, (JV.str "toValidationInfoDoc()"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        return (<- JR.call (<- JR.getField this "viewInterface") "toValidationInfoNode_1" #[l_document])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationViewHelper") "put_4" #[(<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "EXCEPTION"), this, (JV.str "toValidationInfoNode()"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ViewHelper" this #[l_hashMap, l_pageContext]
    let _ <- jfields this
    JR.setField this "viewInterface" (<- JR.callInherited this "ValidationViewHelper" "getViewObject_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPER")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationViewHelper") "putF_3" #[(<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "ValidationViewHelper" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "ValidationViewHelper",
    javaName := "taghelpers.ValidationViewHelper",
    super := "ViewHelper",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_ValidationViewHelper", JV.null), ("viewInterface", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ValidationViewHelper


