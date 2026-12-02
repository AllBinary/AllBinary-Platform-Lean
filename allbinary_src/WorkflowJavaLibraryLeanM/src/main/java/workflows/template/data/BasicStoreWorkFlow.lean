-- Generated Code Do Not Modify
-- package workflows.template.data
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicStoreWorkFlow

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callInherited this "BasicStoreWorkFlow" "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_propertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicWorkFlow" this #[l_propertiesHashMap, l_pageContext]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicStoreWorkFlow",
    javaName := "workflows.template.data.BasicStoreWorkFlow",
    super := "BasicWorkFlow",
    interfaces := #["StoreWorkFlowInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicStoreWorkFlow


