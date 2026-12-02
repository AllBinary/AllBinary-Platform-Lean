-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventorySearchLoopInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "lastPage" (JR.asI (JV.int (-1)))
    JR.setField this "currentPage" (JR.asI (JV.int (-1)))
    JR.setField this "numberOfResultsOnCurrentPage" (JR.asI (JV.int 0))
    JR.setField this "numberOfResults" (JR.asI (JV.int 0))
    JR.setField this "CURRENT" (JV.str "current: ")
    JR.setField this "NUM" (JV.str " num: ")
    JR.setField this "LAST" (JV.str " last: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CURRENT")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "currentPage")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "NUM")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "numberOfResults")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "LAST")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getField this "lastPage")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventorySearchLoopInfo",
    javaName := "views.generic.inventory.InventorySearchLoopInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("lastPage", (JV.int 0)), ("currentPage", (JV.int 0)), ("numberOfResultsOnCurrentPage", (JV.int 0)), ("numberOfResults", (JV.int 0)), ("CURRENT", JV.null), ("NUM", JV.null), ("LAST", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventorySearchLoopInfo


