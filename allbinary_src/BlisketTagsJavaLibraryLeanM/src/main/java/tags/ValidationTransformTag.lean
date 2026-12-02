-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ValidationTransformTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ValidationTransformTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setXsl_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "xslFile" l_value
    let _ := (<- JR.callInherited this "ValidationTransformTag" "setTemplateFile_1" #[(<- JR.getField this "xslFile")])
    pure JV.null


def m_setLogic_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_logic : JV := (JR.arg jargs 0)
    JR.setField this "logic" l_logic
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "ValidationTransformTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "commonStrings") "IS_VALID"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "ValidationTransformTag" "getHelper_0" #[]), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationTransformTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "commonStrings") "IS_VALID"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_addressHelperClass : JV := (<- JR.call (<- JR.callInherited this "ValidationTransformTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_addressHelperClass "getMethod_2" #[(JV.str "validationInfo"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "ValidationTransformTag" "getHelper_0" #[]), JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationTransformTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "commonStrings") "EXCEPTION"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            throw l_e
        else
            throw jex1
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let mut l_request : JV := (<- JR.call (<- JR.getInherited this "ValidationTransformTag" "pageContext") "getRequest_0" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ValidationViewTag Start For: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "ValidationTransformTag" "getName_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nView FIle: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "ValidationTransformTag" "getObjectFile_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nRequest URI: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_request "getRequestURI_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationTransformTag") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "tagStrings") "DO_START_TAG")])
            pure ()
        let _ := (<- JR.callInherited this "ValidationTransformTag" "setHelper_0" #[])
        if JR.truth (<- JR.call this "isValid_0" #[]) then
            let _ := (<- JR.callSuper "TransformTag" this "doStartTag_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "View File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "ValidationTransformTag" "getObjectFile_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nLogic includes body if true=")])
                let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.getField this "logic")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationTransformTag") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "tagStrings") "DO_START_TAG")])
                pure ()
            if JR.truth (<- JR.getField this "logic") then
                return (JR.asI (<- JR.getInherited this "ValidationTransformTag" "EVAL_BODY_INCLUDE"))
            else
                return (JR.asI (<- JR.getInherited this "ValidationTransformTag" "SKIP_BODY"))
            pure ()
        else
            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "ValidationTransformTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "validationInfo_0" #[])])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "View File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "ValidationTransformTag" "getObjectFile_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nisValid()=false")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nLogic skips body if true=")])
                let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.getField this "logic")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationTransformTag") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "ValidationTransformTag" "tagStrings") "DO_START_TAG")])
                pure ()
            if JR.truth (<- JR.getField this "logic") then
                return (JR.asI (<- JR.getInherited this "ValidationTransformTag" "SKIP_BODY"))
            else
                return (JR.asI (<- JR.getInherited this "ValidationTransformTag" "EVAL_BODY_INCLUDE"))
            pure ()
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "ValidationTransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ValidationTransformTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "ValidationTransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ValidationTransformTag" "SKIP_BODY"))
        else
            throw jex2
    pure JV.null


def m_doEndTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_ValidationTransformTag") "putF_3" #[(JV.str "Tag Ended"), this, (JV.str "doEndTag")])
        pure ()
    JR.setField this "logic" (JV.bool true)
    return (JR.asI (<- JR.callSuper "TransformTag" this "doEndTag_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TransformTag" this #[(<- JR.new "ValidatedViewHelperFactory" #[])]
    let _ <- jfields this
    JR.setField this "logic" (JV.bool true)
    pure this

initialize JR.registerClass {
    name := "ValidationTransformTag",
    javaName := "tags.ValidationTransformTag",
    super := "TransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_ValidationTransformTag", JV.null), ("xslFile", JV.null), ("logic", (JV.bool false))],
    statics := #[],
    methods := #[
        ("setXsl_1", #["String"], false, m_setXsl_1), 
        ("setLogic_1", #["boolean"], false, m_setLogic_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("doEndTag_0", #[], false, m_doEndTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ValidationTransformTag


