-- Generated Code Do Not Modify
-- package views.admin.inventory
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
    JR.setField this "id" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getInherited this "DeleteFileValidationView" "basicItemData") "ID")])
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getField this "id")])))) then
            return (JV.bool false)
        JR.setInherited this "DeleteFileValidationView" "itemInterface" (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getField this "id")])
        if JR.truth (<- JR.eq (<- JR.getInherited this "DeleteFileValidationView" "itemInterface") JV.null) then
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
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "id") JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.getField this "id")])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is not valid.<br />")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.call (<- JR.callStatic "InventoryEntityFactory" "getInstance_0" #[]) "getInventoryEntityInstance_0" #[]) "getItem_1" #[(<- JR.getField this "id")]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Item does not exist.<br />")])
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
    return (<- JR.callSuper "InventoryItemView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InventoryItemView" this #[l_transformInfoInterface, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")]
    let _ <- jfields this
    let _ := (<- JR.call this "getFormData_0" #[])
    pure this

initialize JR.registerClass {
    name := "DeleteFileValidationView",
    javaName := "views.admin.inventory.DeleteFileValidationView",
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

end jclass_DeleteFileValidationView


