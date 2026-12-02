-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreWorkFlowTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_StoreWorkFlowTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "viewName" l_value
    let _ := (<- JR.call (<- JR.callInherited this "StoreWorkFlowTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "viewName")])
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StoreWorkFlowTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "PROCESS")])
            pure ()
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "StoreWorkFlowTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "PROCESS"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "StoreWorkFlowTag" "getHelper_0" #[]), JV.null])
        return (JR.asI (<- JR.call l_result "intValue_0" #[]))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_StoreWorkFlowTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "PROCESS"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_StoreWorkFlowTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "tagStrings") "DO_START_TAG")])
            pure ()
        let _ := (<- JR.callInherited this "StoreWorkFlowTag" "setHelper_0" #[])
        return (JR.asI (<- JR.call this "process_0" #[]))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["LicensingException"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "StoreWorkFlowTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreWorkFlowTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "StoreWorkFlowTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "StoreWorkFlowTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HelperTag" this #[(<- JR.new "StoreTagWorkFlowHelperFactory" #[])]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_StoreWorkFlowTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "StoreWorkFlowTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreWorkFlowTag",
    javaName := "tags.StoreWorkFlowTag",
    super := "HelperTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_StoreWorkFlowTag", JV.null), ("viewName", JV.null), ("viewFile", JV.null)],
    statics := #[],
    methods := #[
        ("setName_1", #["String"], false, m_setName_1), 
        ("process_0", #[], false, m_process_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreWorkFlowTag


