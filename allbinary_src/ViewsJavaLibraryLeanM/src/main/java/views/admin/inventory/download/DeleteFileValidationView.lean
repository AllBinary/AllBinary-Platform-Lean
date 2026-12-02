-- Generated Code Do Not Modify
-- package views.admin.inventory.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DeleteFileValidationView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[(<- JR.getInherited this "DeleteFileValidationView" "request")]) "toHashMap_0" #[])
    if JR.truth (<- JR.eq l_hashMap JV.null) then
        throw (<- JR.new "Exception" #[(JV.str "No Request Params Found")])
    JR.setInherited this "DeleteFileValidationView" "id" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getInherited this "DeleteFileValidationView" "basicItemData") "ID")])
    JR.setField this "downloadItemId" (<- JR.call l_hashMap "get_1" #[(<- JR.getStatic "DownloadItemData" "ID")])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "DeleteFileValidationView" "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getInherited this "DeleteFileValidationView" "id")])))) then
            return (JV.bool false)
        let mut l_inventoryEntity : JV := (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[])
        JR.setInherited this "DeleteFileValidationView" "itemInterface" (<- JR.call l_inventoryEntity "getItem_1" #[(<- JR.getInherited this "DeleteFileValidationView" "id")])
        if JR.truth (<- JR.eq (<- JR.getInherited this "DeleteFileValidationView" "itemInterface") JV.null) then
            return (JV.bool false)
        let mut l_downloadItemsEntity : JV := (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[])
        let mut l_vector : JV := (<- JR.call l_downloadItemsEntity "getForItem_2" #[(<- JR.getInherited this "DeleteFileValidationView" "id"), (<- JR.getField this "downloadItemId")])
        if JR.truth (<- JR.ne (<- JR.call l_vector "size_0" #[]) (JV.int 1)) then
            return (JV.bool false)
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getInherited this "DeleteFileValidationView" "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getInherited this "DeleteFileValidationView" "id")])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is not valid.<br />")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getInherited this "DeleteFileValidationView" "id")]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Item does not exist.<br />")])
            pure ()
        let mut l_downloadItemsEntity : JV := (<- JR.call (<- JR.callStatic "DownloadItemsEntityFactory" "getInstance_0" #[]) "getDownloadItemsEntityInstance_0" #[])
        let mut l_vector : JV := (<- JR.call l_downloadItemsEntity "getForItem_2" #[(<- JR.getInherited this "DeleteFileValidationView" "id"), (<- JR.getField this "downloadItemId")])
        if JR.truth (<- JR.eq (<- JR.call l_vector "size_0" #[]) (JV.int 0)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "DownloadItem does not exist.<br />")])
            pure ()
        if JR.truth (<- JR.gt (<- JR.call l_vector "size_0" #[]) (JV.int 1)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "To Many DownloadItems exist.<br />")])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            return (JV.str "Unkown Validation Error.<br />")
        else
            throw jex1
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "DownloadableInventoryItemView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DownloadableInventoryItemView" this #[l_transformInfoInterface, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "DeleteFileValidationView",
    javaName := "views.admin.inventory.download.DeleteFileValidationView",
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

end jclass_DeleteFileValidationView


