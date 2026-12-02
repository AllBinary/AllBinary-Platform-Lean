-- Generated Code Do Not Modify
-- package views.admin.inventory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EditValidationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[(<- JR.getInherited this "EditValidationView" "request")]) "toHashMap_0" #[])
    if JR.truth (<- JR.eq l_hashMap JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "No Request Params Found")])
    JR.setField this "id" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getInherited this "EditValidationView" "basicItemData") "ID")])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getField this "id")])))) then
        return (JV.bool false)
    JR.setInherited this "EditValidationView" "itemInterface" (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getField this "id")])
    if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationView" "itemInterface") JV.null) then
        return (JV.bool false)
    let mut l_downloadable : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.getInherited this "EditValidationView" "itemInterface") "getDownloads_0" #[])]))
    if JR.truth (<- JR.ne l_downloadable (JV.int 0)) then
        let mut l_downloadItemsEntity : JV := (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[])
        JR.setInherited this "EditValidationView" "downloadableItemVector" (<- JR.call l_downloadItemsEntity "getForItem_1" #[(<- JR.call (<- JR.getInherited this "EditValidationView" "itemInterface") "getId_0" #[])])
        pure ()
    return (JV.bool true)


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getField this "id")])))) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is not valid.<br />")])
        pure ()
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getField this "id")]) JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Item does not exist.<br />")])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "InventoryItemView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InventoryItemView" this #[l_transformInfoInterface, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "EditValidationView",
    javaName := "views.admin.inventory.EditValidationView",
    super := "InventoryItemView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("id", JV.null)],
    statics := #[],
    methods := #[
        ("getFormData_0", #[], false, m_getFormData_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EditValidationView


