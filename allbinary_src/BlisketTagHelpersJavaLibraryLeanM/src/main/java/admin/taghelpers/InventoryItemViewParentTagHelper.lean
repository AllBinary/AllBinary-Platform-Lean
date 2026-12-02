-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InventoryItemViewParentTagHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InventoryItemViewParentTagHelper" "instance" (<- JR.new "InventoryItemViewParentTagHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InventoryItemViewParentTagHelper" "instance")


def m_getInventoryItemView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inventoryTag : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_inventoryTag JV.null) then
        let _ := (<- JR.call this "checkForValidationViewHelper_1" #[(<- JR.call l_inventoryTag "getHelper_0" #[])])
        let mut l_validationViewHelper : JV := (<- JR.call l_inventoryTag "getHelper_0" #[])
        let mut l_viewObject : JV := (<- JR.call l_validationViewHelper "getViewObject_0" #[])
        if JR.truth (<- JR.ne (<- JR.call l_viewObject "getTypeId_0" #[]) (<- JR.getStatic "InventoryItemView" "TYPE_ID")) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Must have ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "InventoryItemView and not: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.call l_inventoryTag "getHelper_0" #[]) "getClass_0" #[]) "getName_0" #[])])
            throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])
        return l_viewObject
    else
        throw (<- JR.new "Exception" #[(JV.str "Must have parent tag.")])
    pure JV.null


def m_getDownloadableInventoryItemView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inventoryTag : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_inventoryTag JV.null) then
        let _ := (<- JR.call this "checkForValidationViewHelper_1" #[(<- JR.call l_inventoryTag "getHelper_0" #[])])
        let mut l_validationViewHelper : JV := (<- JR.call l_inventoryTag "getHelper_0" #[])
        let mut l_viewObject : JV := (<- JR.call l_validationViewHelper "getViewObject_0" #[])
        if JR.truth (<- JR.ne (<- JR.call l_viewObject "getTypeId_0" #[]) (<- JR.getStatic "DownloadableInventoryItemView" "TYPE_ID")) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Must have ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "DownloadableInventoryItemView and not: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.call l_inventoryTag "getHelper_0" #[]) "getClass_0" #[]) "getName_0" #[])])
            throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])
        return l_viewObject
    else
        throw (<- JR.new "Exception" #[(JV.str "Must have parent tag.")])
    pure JV.null


def m_getRequestMapInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_inventoryTag : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.ne l_inventoryTag JV.null) then
        let _ := (<- JR.call this "checkForValidationViewHelper_1" #[(<- JR.call l_inventoryTag "getHelper_0" #[])])
        let mut l_validationViewHelper : JV := (<- JR.call l_inventoryTag "getHelper_0" #[])
        let mut l_viewObject : JV := (<- JR.call l_validationViewHelper "getViewObject_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call l_viewObject "getTypeId_0" #[]) (<- JR.getStatic "InventoryItemView" "TYPE_ID")) (do pure (<- JR.ne (<- JR.call l_viewObject "getTypeId_0" #[]) (<- JR.getStatic "DownloadableInventoryItemView" "TYPE_ID")))) then
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Must have ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "specific TYPE_ID and not: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call (<- JR.call l_inventoryTag "getHelper_0" #[]) "getClass_0" #[]) "getName_0" #[])])
            throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])
        return l_viewObject
    else
        throw (<- JR.new "Exception" #[(JV.str "Must have parent tag.")])
    pure JV.null


def m_checkForValidationViewHelper_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_helperObject : JV := (JR.arg jargs 0)
    if JR.truth (JR.not ((<- JR.instanceOf l_helperObject "ValidationViewHelper"))) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Must have ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ValidationViewHelper")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "and not: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_helperObject "getClass_0" #[]) "getName_0" #[])])
        throw (<- JR.new "Exception" #[(<- JR.call l_stringBuffer "toString_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InventoryItemViewParentTagHelper",
    javaName := "admin.taghelpers.InventoryItemViewParentTagHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInventoryItemView_1", #["HelperTag"], false, m_getInventoryItemView_1), 
        ("getDownloadableInventoryItemView_1", #["HelperTag"], false, m_getDownloadableInventoryItemView_1), 
        ("getRequestMapInterface_1", #["HelperTag"], false, m_getRequestMapInterface_1), 
        ("checkForValidationViewHelper_1", #["Any"], false, m_checkForValidationViewHelper_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InventoryItemViewParentTagHelper


