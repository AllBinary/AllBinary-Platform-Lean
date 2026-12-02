-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogoValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getFormData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    JR.setField this "logoFileItem" (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGE")])
    JR.setField this "logoAbPath" (<- JR.new "AbPath" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEPATH")]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    if JR.truth (<- JR.ne (<- JR.getField this "logoFileItem") JV.null) then
        JR.setField this "logoFile" (<- JR.call (<- JR.callStatic "HttpRequestUtil" "getInstance_0" #[]) "generateFileName_1" #[(<- JR.call (<- JR.getField this "logoFileItem") "getName_0" #[])])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "HashMap: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_hashMap "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nLogoFileName: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "logoFile")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getFormData()")])
        pure ()
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_valid : JV := (JV.bool true)
        let mut l_fileData : JV := (<- JR.callStatic "FileData" "getInstance_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "LogoValidation"), this, (<- JR.getField (<- JR.getInherited this "LogoValidation" "commonStrings") "IS_VALID")])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.call (<- JR.getField this "logoAbPath") "toString_0" #[]), (JV.int 0), (JV.int 512)])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "logoPath is invalid: ") (<- JR.call (<- JR.getField this "logoAbPath") "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "LogoValidation" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.getField this "logoFile"), (<- JR.getField l_fileData "MINLEN"), (<- JR.getField l_fileData "MAXLEN")])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "logoFile is invalid: ") (<- JR.getField this "logoFile")), this, (<- JR.getField (<- JR.getInherited this "LogoValidation" "commonStrings") "IS_VALID")])
                pure ()
            return (JV.bool false)
        if JR.truth (<- JR.getField this "isFile") then
            if JR.truth (<- JR.eq (<- JR.getField this "logoFileItem") JV.null) then
                return (JV.bool false)
            if JR.truth (<- JR.cor (<- JR.gt (<- JR.call (<- JR.getField this "logoFileItem") "getSize_0" #[]) (<- JR.getField l_fileData "MAXIMAGEFILESIZE")) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "logoFileItem") "getSize_0" #[]) (<- JR.getField l_fileData "MINIMAGEFILESIZE")))) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Image File Is Not The Right Size. ") (<- JR.getField l_fileData "MINIMAGEFILESIZE")) (JV.str "< > ")) (<- JR.getField l_fileData "MAXIMAGEFILESIZE")), this, (<- JR.getField (<- JR.getInherited this "LogoValidation" "commonStrings") "IS_VALID")])
                    pure ()
                return (JV.bool false)
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Logo Validation: ") l_valid), this, (<- JR.getField (<- JR.getInherited this "LogoValidation" "commonStrings") "IS_VALID")])
            pure ()
        return l_valid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getInherited this "LogoValidation" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Logo is not valid.")])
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


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGE"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    if JR.truth (<- JR.ne (<- JR.getField this "logoFile") JV.null) then
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEPATH"), (<- JR.call (<- JR.getField this "logoAbPath") "toString_0" #[])])
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEFILENAME"), (<- JR.getField this "logoFile")])
        pure ()
    else
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEPATH"), JV.null])
        let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEFILENAME"), (<- JR.getField this "logoFile")])
        pure ()
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (<- JR.call this "toHashMap_0" #[])
    return (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "NAME"), l_hashMap])


def m_processLogoFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Processing logoFile: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "logoAbPath") "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "logoFile")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "processLogoFile()")])
        pure ()
    let _ := (<- JR.call (<- JR.new "LogoImageFileUtil" #[(<- JR.getField this "logoAbPath"), (<- JR.getField this "logoFile")]) "saveFiles_1" #[(<- JR.getField this "logoFileItem")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "isFile" (JV.bool false)
    JR.setField this "logoAbPath" JV.null
    JR.setField this "logoFile" JV.null
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "isFile" (JV.bool false)
    JR.setField this "logoAbPath" (<- JR.new "AbPath" #[(<- JR.call (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEPATH"), (<- JR.call l_node "getChildNodes_0" #[])]) "getNodeValue_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    JR.setField this "logoFile" (<- JR.call (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "LogoData" "getInstance_0" #[]) "IMAGEFILENAME"), (<- JR.call l_node "getChildNodes_0" #[])]) "getNodeValue_0" #[])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Validation" this #[]
    let _ <- jfields this
    JR.setField this "isFile" (JV.bool true)
    let _ := (<- JR.call this "getFormData_1" #[l_hashMap])
    pure this

initialize JR.registerClass {
    name := "LogoValidation",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation",
    super := "Validation",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("logoFileItem", JV.null), ("logoAbPath", JV.null), ("logoFile", JV.null), ("isFile", (JV.bool false))],
    statics := #[],
    methods := #[
        ("getFormData_1", #["HashMap"], false, m_getFormData_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("processLogoFile_0", #[], false, m_processLogoFile_0), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogoValidation


