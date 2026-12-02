-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitHelperFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    return (<- JR.callStatic "HelperFactory" "getInstance_4" #[(<- JR.getStatic "InitHelperFactory" "FACTORYNAME"), (<- JR.getStatic "InitHelperFactory" "CLASSNAME"), l_hashMap, l_pageContext])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitHelperFactory",
    javaName := "admin.taghelpers.InitHelperFactory",
    super := "Object",
    interfaces := #["TagHelperFactoryInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("CLASSNAME", (JV.str "admin.taghelpers.InitHelper")), ("FACTORYNAME", (JV.str "InitHelperFactory"))],
    methods := #[
        ("getInstance_2", #["HashMap", "PageContext"], false, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitHelperFactory


