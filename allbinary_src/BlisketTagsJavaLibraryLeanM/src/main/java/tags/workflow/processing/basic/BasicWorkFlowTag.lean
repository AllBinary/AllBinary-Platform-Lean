-- Generated Code Do Not Modify
-- package tags.workflow.processing.basic
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicWorkFlowTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_BasicWorkFlowTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_BasicWorkFlowTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicWorkFlowTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "BasicWorkFlowTag" "tagStrings") "DO_START_TAG")])
            pure ()
        let _ := (<- JR.call (<- JR.callInherited this "BasicWorkFlowTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "DynamicObjectData" "NAME"), (JV.str "workflows.template.data.BasicStoreWorkFlow")])
        return (JR.asI (<- JR.callSuper "StoreWorkFlowTag" this "doStartTag_0" #[]))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "BasicWorkFlowTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "BasicWorkFlowTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "StoreWorkFlowTag" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_BasicWorkFlowTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "BasicWorkFlowTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "BasicWorkFlowTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "BasicWorkFlowTag",
    javaName := "tags.workflow.processing.basic.BasicWorkFlowTag",
    super := "StoreWorkFlowTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_BasicWorkFlowTag", JV.null)],
    statics := #[],
    methods := #[
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicWorkFlowTag


