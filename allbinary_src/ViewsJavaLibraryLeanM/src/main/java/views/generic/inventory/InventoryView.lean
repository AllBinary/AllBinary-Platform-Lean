-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InventoryView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryView") "putF_3" #[(JV.str "Starting"), this, (JV.str "toXmlNode")])
            pure ()
        let mut l_inventoryEntityInterface : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
        let mut l_inventoryNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getStatic "InventoryData" "INVENTORY")])
        let mut l_itemVector : JV := (<- JR.call l_inventoryEntityInterface "getItems_1" #[(<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call (<- JR.callInherited this "InventoryView" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])])])
        let _ := (<- JR.call l_inventoryNode "appendChild_1" #[(<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getStatic "SearchData" "TOTAL_NUMBER_ITEMS_ON_THIS_PAGE"), (<- JR.call (<- JR.new "Integer" #[(<- JR.call l_itemVector "size_0" #[])]) "toString_0" #[])])])
        let mut l_size : JV := (JR.asI (<- JR.call l_itemVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_itemInterface : JV := (<- JR.call l_itemVector "get_1" #[l_index])
                if JR.truth (<- JR.ne l_itemInterface JV.null) then
                    let mut l_node : JV := (<- JR.call (<- JR.new "BasicItemView" #[l_itemInterface, (<- JR.new "BasicArrayListD" #[])]) "toXmlNode_1" #[l_document])
                    let _ := (<- JR.call l_inventoryNode "appendChild_1" #[l_node])
                    pure ()
                else
                    let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryView") "putF_3" #[(JV.str "Inventory"), this, (JV.str "toXmlNode")])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_inventoryNode
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryView" "commonStrings") "FAILURE"), this, (JV.str "toXmlNode"), l_e])
                pure ()
            throw l_e
        else
            throw jex0
    pure JV.null


def m_addDomNodeInterfaces_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.callInherited this "InventoryView" "addDomNodeInterface_1" #[this])
    pure JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call this "addDomNodeInterfaces_0" #[])
        return (<- JR.callSuper "HttpStoreComponentView" this "view_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to view Inventory")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InventoryView") "put_4" #[(<- JR.getField (<- JR.getInherited this "InventoryView" "commonStrings") "EXCEPTION"), this, (JV.str "view()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventoryView",
    javaName := "views.generic.inventory.InventoryView",
    super := "HttpStoreComponentView",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil_InventoryView", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("addDomNodeInterfaces_0", #[], false, m_addDomNodeInterfaces_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryView


