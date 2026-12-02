-- Generated Code Do Not Modify
-- package views.admin.inventory.download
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
    JR.setInherited this "EditValidationView" "id" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getInherited this "EditValidationView" "basicItemData") "ID")])
    JR.setField this "downloadItemId" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "ID")])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "EditValidationView" "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getInherited this "EditValidationView" "id")])))) then
        return (JV.bool false)
    JR.setInherited this "EditValidationView" "itemInterface" (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getInherited this "EditValidationView" "id")])
    if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationView" "itemInterface") JV.null) then
        return (JV.bool false)
    let mut l_downloadable : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.getInherited this "EditValidationView" "itemInterface") "getDownloads_0" #[])]))
    if JR.truth (<- JR.ne l_downloadable (JV.int 0)) then
        let mut l_downloadItemsEntity : JV := (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[])
        let mut l_vector : JV := (<- JR.call l_downloadItemsEntity "getForItem_2" #[(<- JR.getInherited this "EditValidationView" "id"), (<- JR.getField this "downloadItemId")])
        if JR.truth (<- JR.ne (<- JR.call l_vector "size_0" #[]) (JV.int 1)) then
            return (JV.bool false)
        JR.setInherited this "EditValidationView" "downloadableItem" (<- JR.call l_vector "get_1" #[(JV.int 0)])
        pure ()
    else
        return (JV.bool false)
    return (JV.bool true)


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "EditValidationView" "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getInherited this "EditValidationView" "id")])))) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is not valid.<br />")])
        pure ()
    if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getInherited this "EditValidationView" "id")]) JV.null) then
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Item does not exist.<br />")])
        pure ()
    let mut l_downloadable : JV := (JR.asI (<- JR.callStatic "Integer" "parseInt_1" #[(<- JR.call (<- JR.getInherited this "EditValidationView" "itemInterface") "getDownloads_0" #[])]))
    if JR.truth (<- JR.ne l_downloadable (JV.int 0)) then
        if JR.truth (<- JR.eq (<- JR.getInherited this "EditValidationView" "downloadableItem") JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "DownloadableItem does not exist for item.<br />")])
            pure ()
        pure ()
    else
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Item should not have DownloadableItem.<br />")])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "DownloadableInventoryItemView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DownloadableInventoryItemView" this #[l_transformInfoInterface, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "EditValidationView",
    javaName := "views.admin.inventory.download.EditValidationView",
    super := "DownloadableInventoryItemView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("downloadItemId", JV.null)],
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


