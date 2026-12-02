-- Generated Code Do Not Modify
-- package views.generic.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventorySearchProductUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "ITEM_NOT_FOUND" (JV.str "Item Not Found.")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InventorySearchProductUtil" "instance" (<- JR.new "InventorySearchProductUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InventorySearchProductUtil" "instance")


def m_getProduct_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_searchRequest : JV := (JR.arg jargs 1)
    let mut l_product : JV := (JR.arg jargs 2)
    try
        let mut l_inventoryEntityInterface : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
        let mut l_itemInterface : JV := (<- JR.call l_inventoryEntityInterface "getItem_1" #[l_product])
        if JR.truth (<- JR.ne l_itemInterface JV.null) then
            let mut l_viewDocumentInterface : JV := (<- JR.callStatic "TransformStoreDocumentFactory" "getInstance_1" #[l_searchRequest])
            let _ := (<- JR.call (<- JR.call l_viewDocumentInterface "getBaseNode_0" #[]) "appendChild_1" #[(<- JR.call (<- JR.new "BasicItemView" #[l_itemInterface, (<- JR.new "BasicArrayListD" #[])]) "toXmlNode_1" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[])])])
            let mut l_success : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.call l_viewDocumentInterface "getDoc_0" #[])])
            let mut l_outputStr : JV := (<- JR.call (<- JR.new "StoreTransformer" #[l_abeClientInformation, (<- JR.new "TransformInfoHttpSearch" #[l_searchRequest])]) "translate_1" #[l_success])
            return l_outputStr
        else
            return (<- JR.getField this "ITEM_NOT_FOUND")
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRODUCTSEARCHLOGGINGERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "FAILURE"), this, (JV.str "getProduct"), l_e])
                pure ()
            throw (<- JR.new "Exception" #[(JV.str "Failed to getProduct")])
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventorySearchProductUtil",
    javaName := "views.generic.inventory.InventorySearchProductUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("ITEM_NOT_FOUND", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getProduct_3", #["AbeClientInformationInterface", "SearchRequest", "String"], false, m_getProduct_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventorySearchProductUtil


