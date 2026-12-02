-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item.download
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadableItemValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[])])))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getSystem_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSystem_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSystem_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getPlatform_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getPlatform_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getPlatform_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getSpecialName_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSpecialName_0" #[]) "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSpecialName_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getVersion_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getVersion_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getVersion_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getChanges_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getChanges_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getChanges_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            return (JV.bool false)
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getSize_0" #[]) JV.null) then
            return (JV.bool false)
        else
            let mut l_size : JV := (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSize_0" #[]) "toString_0" #[])
            if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_size "length_0" #[]) (JV.int 1)) (do pure (<- JR.gt (<- JR.call l_size "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
                return (JV.bool false)
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getValidTime_0" #[]) JV.null) then
            return (JV.bool false)
        else
            let mut l_size : JV := (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getValidTime_0" #[]) "toString_0" #[])
            if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_size "length_0" #[]) (JV.int 1)) (do pure (<- JR.gt (<- JR.call l_size "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
                return (JV.bool false)
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getRetries_0" #[]) JV.null) then
            return (JV.bool false)
        else
            let mut l_size : JV := (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getRetries_0" #[]) "toString_0" #[])
            if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_size "length_0" #[]) (JV.int 1)) (do pure (<- JR.gt (<- JR.call l_size "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
                return (JV.bool false)
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "DownloadableItemValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is invalid. Must be number < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXNUM")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 digits.<br/>")])
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[]) JV.null) (do pure (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[(<- JR.call (<- JR.getField this "downloadableItem") "getId_0" #[])])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is invalid. Must be > 0.<br/>")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getSystem_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSystem_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSystem_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "System value is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXSTRING")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters long.<br/>")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getPlatform_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getPlatform_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getPlatform_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Platform value is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXSTRING")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters long.<br/>")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getSpecialName_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSpecialName_0" #[]) "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSpecialName_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Special Name value is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXSTRING")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters long.<br/>")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getVersion_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getVersion_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getVersion_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Version value is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXSTRING")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 characters long.<br/>")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getChanges_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getChanges_0" #[]) "length_0" #[]) (JV.int 0)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getChanges_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Changes value is invalid. Must be < ")])
            let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXBLOB")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and >= 0 characters long.<br/>")])
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getSize_0" #[]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Size is null")])
            pure ()
        else
            let mut l_size : JV := (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getSize_0" #[]) "toString_0" #[])
            if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_size "length_0" #[]) (JV.int 1)) (do pure (<- JR.gt (<- JR.call l_size "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "File Size is invalid. Must be number < ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXNUM")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 digits.<br/>")])
                pure ()
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getValidTime_0" #[]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Valid Time is null")])
            pure ()
        else
            let mut l_size : JV := (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getValidTime_0" #[]) "toString_0" #[])
            if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_size "length_0" #[]) (JV.int 1)) (do pure (<- JR.gt (<- JR.call l_size "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Valid Time is invalid. Must be number < ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXNUM")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 digits.<br/>")])
                pure ()
            pure ()
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "downloadableItem") "getRetries_0" #[]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Retries is null")])
            pure ()
        else
            let mut l_size : JV := (<- JR.call (<- JR.call (<- JR.getField this "downloadableItem") "getRetries_0" #[]) "toString_0" #[])
            if JR.truth (<- JR.cor (<- JR.lt (<- JR.call l_size "length_0" #[]) (JV.int 1)) (do pure (<- JR.gt (<- JR.call l_size "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Retries is invalid. Must be number < ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.getStatic "AbSqlData" "MAXNUM")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " and > 0 digits.<br/>")])
                pure ()
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Validating Form")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_downloadableItem : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "downloadableItem" l_downloadableItem
    pure this

initialize JR.registerClass {
    name := "DownloadableItemValidation",
    javaName := "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation",
    super := "Validation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("downloadableItem", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_1", #["DownloadableItem"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadableItemValidation


