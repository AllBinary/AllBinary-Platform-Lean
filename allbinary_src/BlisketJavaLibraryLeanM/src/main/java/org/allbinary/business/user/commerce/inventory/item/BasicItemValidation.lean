-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.inventory.item
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicItemValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "MAXWEIGHT" (JR.asI (JV.int 14))
    JR.setField this "MAXPRICE" (JR.asI (JV.int 14))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[])])))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[])])))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[])])))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) "length_0" #[]) (<- JR.getField this "MAXWEIGHT")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[])])))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getEnabled_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getEnabled_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getEnabled_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getNewOrUsed_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNewOrUsed_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNewOrUsed_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getSummary_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSummary_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSummary_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getDescription_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDescription_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDescription_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getKeywords_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getKeywords_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getKeywords_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getType_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getType_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getType_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getPrice_0" #[]) JV.null) (do pure (JR.not (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getPrice_0" #[]) "isValid_0" #[])))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getCustoms_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCustoms_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCustoms_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getDownloads_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDownloads_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDownloads_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getGroups_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getGroups_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getGroups_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getOptions_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getOptions_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getOptions_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getPermissions_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getPermissions_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getPermissions_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getSpecials_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSpecials_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSpecials_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            return (JV.bool false)
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "BasicItemValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Id is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getId_0" #[])])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Id is invalid. Must be > 0.<br />")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Number of items is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getNumber_0" #[])])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Number of items value is not a valid number.<br />")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Number in baskets is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getInBaskets_0" #[])])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "In Baskets value is not a valid number.<br />")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) "length_0" #[]) (<- JR.getField this "MAXWEIGHT")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Weight value is invalid. Must be < ") (<- JR.getField this "MAXWEIGHT")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cand (<- JR.ne (<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[]) JV.null) (do pure (JR.not (<- JR.call l_stringValidationUtil "isNumber_1" #[(<- JR.call (<- JR.getField this "itemInterface") "getWeight_0" #[])])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Weight value is not a valid number.<br />")])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getEnabled_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getEnabled_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getEnabled_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "For Sale value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXSTRING")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getNewOrUsed_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNewOrUsed_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getNewOrUsed_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "New Or Used value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXSTRING")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getSummary_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSummary_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSummary_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Summary value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXSTRING")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getDescription_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDescription_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDescription_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXBLOB")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Description value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXBLOB")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getKeywords_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getKeywords_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getKeywords_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Keywords value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXSTRING")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCategory_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Category value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXSTRING")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getType_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getType_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getType_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXSTRING")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Type value is invalid. Must be < ") (<- JR.getStatic "AbSqlData" "MAXSTRING")) (JV.str " and > 0 characters long.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getPrice_0" #[]) JV.null) (do pure (JR.not (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getPrice_0" #[]) "isValid_0" #[])))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Price value is invalid. Must be < ") (<- JR.getField this "MAXPRICE")) (JV.str " and > 0 in length.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getCustoms_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCustoms_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getCustoms_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Custom items value is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getDownloads_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDownloads_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getDownloads_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Downloadable item value is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getGroups_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getGroups_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getGroups_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Group item value is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getOptions_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getOptions_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getOptions_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Option item value is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getPermissions_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getPermissions_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getPermissions_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Permission item value is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
            pure ()
        if JR.truth (<- JR.cor (<- JR.cor (<- JR.eq (<- JR.call (<- JR.getField this "itemInterface") "getSpecials_0" #[]) JV.null) (do pure (<- JR.lt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSpecials_0" #[]) "length_0" #[]) (JV.int 1)))) (do pure (<- JR.gt (<- JR.call (<- JR.call (<- JR.getField this "itemInterface") "getSpecials_0" #[]) "length_0" #[]) (<- JR.getStatic "AbSqlData" "MAXNUM")))) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (<- JR.concat (JV.str "Special item value is invalid. Must be number < ") (<- JR.getStatic "AbSqlData" "MAXNUM")) (JV.str " and > 0 digits.<br />"))])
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
    let mut l_itemInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "itemInterface" l_itemInterface
    pure this

initialize JR.registerClass {
    name := "BasicItemValidation",
    javaName := "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation",
    super := "Validation",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("MAXWEIGHT", (JV.int 0)), ("MAXPRICE", (JV.int 0)), ("itemInterface", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("jinit_1", #["ItemInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicItemValidation


