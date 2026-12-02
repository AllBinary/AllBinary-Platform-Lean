-- Generated Code Do Not Modify
-- package workflows.template.data
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicWorkFlow

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call this "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")])


def m_getPropertiesHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "propertiesHashMap")


def m_getPageContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "pageContext")


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "WORKFLOW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "PROCESS")])
        pure ()
    if JR.truth (<- JR.call (<- JR.call (<- JR.getField this "validationDomNodeInterface") "isValid_0" #[]) "booleanValue_0" #[]) then
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call (<- JR.getField this "validationDomNodeInterface") "view_0" #[])])
        return (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getStatic "TagSupport" "EVAL_BODY_INCLUDE")])
    else
        let _ := (<- JR.call (<- JR.call (<- JR.getField this "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call (<- JR.getField this "validationDomNodeInterface") "validationInfo_0" #[])])
        return (<- JR.callStatic "Integer" "valueOf_1" #[(<- JR.getStatic "TagSupport" "SKIP_BODY")])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "WORKFLOW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Properties: ") (<- JR.call l_propertiesHashMap "toString_0" #[])), this, (JV.str "BasicWorkFlow()")])
        pure ()
    JR.setField this "propertiesHashMap" l_propertiesHashMap
    JR.setField this "pageContext" l_pageContext
    JR.setField this "validationDomNodeInterface" (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), l_propertiesHashMap, l_pageContext])
    pure this

initialize JR.registerClass {
    name := "BasicWorkFlow",
    javaName := "workflows.template.data.BasicWorkFlow",
    super := "Object",
    interfaces := #["WorkFlowInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abeClientInformation", JV.null), ("validationDomNodeInterface", JV.null), ("propertiesHashMap", JV.null), ("pageContext", JV.null)],
    statics := #[],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("getPropertiesHashMap_0", #[], false, m_getPropertiesHashMap_0), 
        ("getPageContext_0", #[], false, m_getPageContext_0), 
        ("process_0", #[], false, m_process_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicWorkFlow


