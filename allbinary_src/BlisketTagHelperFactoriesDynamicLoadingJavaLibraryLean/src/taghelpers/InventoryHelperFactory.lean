-- Generated Code Do Not Modify
-- package taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryHelperFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    return (<- JR.callStatic "HelperFactory" "getInstance_4" #[(<- JR.getStatic "InventoryHelperFactory" "FACTORYNAME"), (<- JR.getStatic "InventoryHelperFactory" "CLASSNAME"), l_hashMap, l_pageContext])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventoryHelperFactory",
    javaName := "taghelpers.InventoryHelperFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("CLASSNAME", (JV.str "taghelpers.InventoryHelper")), ("FACTORYNAME", (JV.str "taghelpers.InventoryHelperFactory"))],
    methods := #[
        ("getInstance_2", #["HashMap", "PageContext"], true, m_getInstance_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryHelperFactory


