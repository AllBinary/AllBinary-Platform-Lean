-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryTag

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.callInherited this "InventoryTag" "isEnabled_0" #[]) then
            if JR.truth (<- JR.ne (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) JV.null) then
                if JR.truth (<- JR.cand (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "BACKUP")]) (JV.int 0)) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getStatic "GLOBALS2" "RESTORE")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "InventoryTag" "commonStrings") "CREATE")]) (JV.int 0)))) (do pure (<- JR.ne (<- JR.call (<- JR.callInherited this "InventoryTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.getInherited this "InventoryTag" "commonStrings") "DROP")]) (JV.int 0)))) then
                    let mut l_parentTag : JV := (<- JR.callInherited this "InventoryTag" "getParent_0" #[])
                    let _ := (<- JR.call (<- JR.callStatic "ParentInventoryTagHelper" "getInstance_0" #[]) "isValid_2" #[this, l_parentTag])
                    let _ := (<- JR.call (<- JR.callInherited this "InventoryTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getStatic "AbTagData" "PARENT"), l_parentTag])
                    let _ := (<- JR.call (<- JR.callInherited this "InventoryTag" "getPropertiesHashMap_0" #[]) "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
                    pure ()
                return (JR.asI (<- JR.callSuper "TableTag" this "doStartTag_0" #[]))
            pure ()
        return (JR.asI (<- JR.getInherited this "InventoryTag" "SKIP_BODY"))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "InventoryTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "InventoryTag" "SKIP_BODY"))
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "TableTag" this #[]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "InventoryTag" "setTagHelperFactory_1" #[(<- JR.new "InventoryHelperFactory" #[])])
    let _ := (<- JR.callInherited this "InventoryTag" "setTagRequestHelperFactory_1" #[(<- JR.new "InventoryRequestHelperFactory" #[])])
    pure this

initialize JR.registerClass {
    name := "InventoryTag",
    javaName := "admin.tags.InventoryTag",
    super := "TableTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("storeName", JV.null)],
    statics := #[],
    methods := #[
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryTag


