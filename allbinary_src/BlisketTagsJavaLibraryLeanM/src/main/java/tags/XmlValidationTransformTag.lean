-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlValidationTransformTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_XmlValidationTransformTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "XmlValidationTransformTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "XmlValidationTransformTag" "commonStrings") "IS_VALID"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "XmlValidationTransformTag" "getHelper_0" #[]), JV.null])
        return (<- JR.call l_result "booleanValue_0" #[])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_XmlValidationTransformTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "XmlValidationTransformTag" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "XmlValidationTransformTag" "commonStrings") "IS_VALID"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.callInherited this "XmlValidationTransformTag" "setHelper_0" #[])
        if JR.truth (<- JR.call this "isValid_0" #[]) then
            let _ := (<- JR.callSuper "TransformTag" this "doStartTag_0" #[])
            return (JR.asI (<- JR.getInherited this "XmlValidationTransformTag" "EVAL_BODY_INCLUDE"))
        else
            let _ := (<- JR.callSuper "TransformTag" this "doStartTag_0" #[])
            return (JR.asI (<- JR.getInherited this "XmlValidationTransformTag" "SKIP_BODY"))
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "XmlValidationTransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "XmlValidationTransformTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "XmlValidationTransformTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "XmlValidationTransformTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TransformTag" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "XmlValidationTransformTag",
    javaName := "tags.XmlValidationTransformTag",
    super := "TransformTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_XmlValidationTransformTag", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlValidationTransformTag


