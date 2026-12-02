-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransformInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    JR.setField this "isChild" (JV.bool false)
    JR.setField this "data" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_override_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    let mut l_aName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "NAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aName])) then
        JR.setField this "name" l_aName
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TransformInfo properties overridden for: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getName_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\n properties: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_hashMap "toString_0" #[])])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "override(HashMap hashMap)")])
        pure ()
    let mut l_aStoreName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aStoreName])) then
        JR.setField this "storeName" l_aStoreName
        pure ()
    let mut l_aObjectFileName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTFILENAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aObjectFileName])) then
        JR.setField this "objectFileName" l_aObjectFileName
        pure ()
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "storeName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let mut l_fileAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_aObject : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECT")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aObject])) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TransformInfo override view Object for: ") (<- JR.call this "getName_0" #[])), this, (JV.str "override(HashMap hashMap)")])
            pure ()
        let mut l_fileDataString : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoObjectData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoObjectData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[(<- JR.new "AbPath" #[(<- JR.call l_fileAbPath "toString_0" #[]), l_aObject])])
        if JR.truth (<- JR.ne l_fileDataString JV.null) then
            JR.setField this "anyType" l_fileDataString
            pure ()
        pure ()
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG")])])) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TransformInfo override ObjectConfig for: ") (<- JR.call this "getName_0" #[])), this, (JV.str "override(HashMap hashMap)")])
            pure ()
        let _ := (<- JR.call this "setObjectConfig_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG")])])
        pure ()
    let mut l_objectConfigFileName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_objectConfigFileName])) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TransformInfo override ObjectConfig File for: ") (<- JR.call this "getName_0" #[])), this, (JV.str "override(HashMap hashMap)")])
            pure ()
        let _ := (<- JR.call this "setObjectConfigFile_1" #[l_objectConfigFileName])
        pure ()
    let mut l_type : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "OutputTypeData" "getInstance_0" #[]) "NAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_type])) then
        if JR.truth (<- JR.eq (<- JR.call this "getObjectConfigInterface_0" #[]) JV.null) then
            let _ := (<- JR.call this "setObjectConfigInterface_1" #[(<- JR.new "TransformInfoObjectConfig" #[this])])
            pure ()
        let _ := (<- JR.call (<- JR.call this "getObjectConfigInterface_0" #[]) "setOutputTypeName_1" #[l_type])
        pure ()
    let mut l_aTemplateFileName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "TEMPLATEFILENAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aTemplateFileName])) then
        JR.setField this "templateFileName" l_aTemplateFileName
        pure ()
    let mut l_aTemplate : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "TEMPLATE")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aTemplate])) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TransformInfo override Template for: ") (<- JR.call this "getName_0" #[])), this, (JV.str "override(HashMap hashMap)")])
            pure ()
        let mut l_fileDataString : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoTemplateData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[(<- JR.new "AbPath" #[(<- JR.call l_fileAbPath "toString_0" #[]), l_aTemplate])])
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_fileDataString])) then
            JR.setField this "template" l_fileDataString
            pure ()
        pure ()
    let mut l_aDataFileName : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "DATAFILENAME")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aDataFileName])) then
        JR.setField this "dataFileName" l_aDataFileName
        pure ()
    let mut l_aData : JV := (<- JR.call l_hashMap "get_1" #[(<- JR.getField l_transformInfoData "DATA")])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_aData])) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "TransformInfo override Data for: ") (<- JR.call this "getName_0" #[])), this, (JV.str "override(HashMap hashMap)")])
            pure ()
        let mut l_fileDataString : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoDataData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoDataData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[(<- JR.new "AbPath" #[(<- JR.call l_fileAbPath "toString_0" #[]), l_aData])])
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_fileDataString])) then
            JR.setField this "data" l_fileDataString
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        l_stringBuffer := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Name: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_aName])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nTemp Object File: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_aObject])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nTemp Object Config File: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getObjectConfigFilePath_0" #[]) "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nTemp Template File: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_aTemplate])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nTemp Data File: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_aData])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nStore Name: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_aStoreName])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nObjectFile: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getObjectFile_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "->TransformInfo")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "TransformInfoInterface(HashMap)")])
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "TAGHELPERFACTORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call this "log_0" #[]), this, (JV.str "override")])
        pure ()
    pure JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Name: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "name")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nObject File: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "objectFileName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nObject Config File Path: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getObjectConfigFile_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nTemplate File: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "templateFileName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nData File: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "dataFileName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nStore Name: ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "storeName")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call this "getObjectFile_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "->TransformInfo")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TransformInfoInterface(HashMap)")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_setName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "name" l_value
    pure JV.null


def m_setStoreName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "storeName" l_value
    pure JV.null


def m_getStoreName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "storeName")


def m_setObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    JR.setField this "anyType" l_anyType
    pure JV.null


def m_setObjectFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectFileName" l_value
    pure JV.null


def m_setTemplate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "template" l_value
    pure JV.null


def m_setTemplateFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "templateFileName" l_value
    pure JV.null


def m_setObjectConfigFileName_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectConfigFileName" l_value
    pure JV.null


def m_setObjectConfigFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "objectConfigFileName" l_value
    let _ := (<- JR.call this "setObjectConfigInterface_1" #[(<- JR.call (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), this, (<- JR.call this "getObjectConfigFilePath_0" #[])])])
    pure JV.null


def m_setObjectConfig_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_value])
    let _ := (<- JR.call this "setObjectConfigInterface_1" #[(<- JR.call (<- JR.callStatic "TransformInfoObjectConfigAndManipulatorFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), this, l_document])])
    pure JV.null


def m_setDataFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "dataFileName" l_value
    pure JV.null


def m_setData_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "data" l_value
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def m_getObject_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "anyType")


def m_getObjectFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "objectFileName")


def m_getTemplate_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "template")


def m_getTemplateFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "templateFileName")


def m_getTemplateFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbFilePath" #[(<- JR.call this "getTemplateFile_0" #[])])


def m_getObjectConfigFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbFilePath" #[(<- JR.call this "getObjectConfigFile_0" #[])])


def m_getDataFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AbFilePath" #[(<- JR.call this "getDataFile_0" #[])])


def m_getObjectConfigFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "objectConfigFileName")


def m_getData_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    let mut l_dataFileString : JV := (<- JR.call this "getDataFile_0" #[])
    if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_dataFileString])) then
        try
            let mut l_fileData : JV := (<- JR.call (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "TransformInfoDataData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "TransformInfoDataData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")]) "get_1" #[(<- JR.call this "getDataFilePath_0" #[])])
            if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.getField this "data")])) then
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Data File overriding existing data: ") (<- JR.call this "getDataFilePath_0" #[])), this, (JV.str "getData()")])
                    pure ()
                pure ()
            JR.setField this "data" l_fileData
            pure ()
        catch jex0 =>
            if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                let mut l_e : JV := jex0
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Could Not Load Data from: ") (<- JR.call this "getDataFile_0" #[])), this, (JV.str "getData()"), l_e])
                    pure ()
                pure ()
            else
                throw jex0
        pure ()
    try
        if JR.truth (JR.not (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.getField this "data")])) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Data: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[(<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.getField this "data")])])), this, (JV.str "getData()")])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Name: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "name")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nEmpty Data For: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_dataFileString])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\nPath: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getDataFilePath_0" #[]) "toFileSystemString_0" #[])])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "getData()")])
                    pure ()
                pure ()
            pure ()
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.concat (JV.str "Could Not Preview Data: ") (<- JR.getField this "data")), this, (JV.str "getData()"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    return (<- JR.getField this "data")


def m_getDataDocument_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_localData : JV := (<- JR.call this "getData_0" #[])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_localData]) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "No Data So Creating New Document"), this, (JV.str "getDataDocument()")])
            pure ()
        return (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    else
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[l_localData])
        return l_document
    pure JV.null


def m_getDataFile_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "dataFileName")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoData : JV := (<- JR.callStatic "TransformInfoData" "getInstance_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "NAME"), (<- JR.getField this "name")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "storeName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "OBJECTFILENAME"), (<- JR.getField this "objectFileName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "OBJECT"), (<- JR.getField this "anyType")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "OBJECTCONFIGFILENAME"), (<- JR.call this "getObjectConfigFile_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "OBJECTCONFIG"), (<- JR.callStatic "Encoder" "encode_1" #[(<- JR.call (<- JR.call (<- JR.call this "getObjectConfigInterface_0" #[]) "toString_0" #[]) "getBytes_0" #[])])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "TEMPLATEFILENAME"), (<- JR.getField this "templateFileName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "TEMPLATE"), (<- JR.getField this "template")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "DATAFILENAME"), (<- JR.getField this "dataFileName")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_transformInfoData "DATA"), (<- JR.callStatic "Encoder" "encode_1" #[(<- JR.call (<- JR.getField this "data") "getBytes_0" #[])])])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "EntryData" "getInstance_0" #[]) "LASTMODIFIED"), l_time])
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "name")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "storeName")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "objectFileName")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "anyType")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call this "getObjectConfigFile_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callStatic "Encoder" "encode_1" #[(<- JR.call (<- JR.call (<- JR.call this "getObjectConfigInterface_0" #[]) "toString_0" #[]) "getBytes_0" #[])])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "templateFileName")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "template")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "dataFileName")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.callStatic "Encoder" "encode_1" #[(<- JR.call (<- JR.getField this "data") "getBytes_0" #[])])])
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let mut l_time : JV := (<- JR.new "String" #[(<- JR.call (<- JR.new "Long" #[(<- JR.call l_calendar "getTimeInMillis_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[l_time])
    let _ := (<- JR.call l_vector "add_1" #[l_time])
    return l_vector


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getName_0" #[])


def m_setChild_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "isChild" (JV.bool true)
    pure JV.null


def m_isChild_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isChild")


def m_getObjectConfigInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "objectConfigInterface")


def m_setObjectConfigInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objectConfigInterface : JV := (JR.arg jargs 0)
    JR.setField this "objectConfigInterface" l_objectConfigInterface
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    pure this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_objectFileName : JV := (JR.arg jargs 1)
    let mut l_objectConfigFileName : JV := (JR.arg jargs 2)
    let mut l_templateFileName : JV := (JR.arg jargs 3)
    let mut l_dataFileName : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setName_1" #[l_name])
    let _ := (<- JR.call this "setObjectFile_1" #[l_objectFileName])
    let _ := (<- JR.call this "setObjectConfigFile_1" #[l_objectConfigFileName])
    let _ := (<- JR.call this "setTemplateFile_1" #[l_templateFileName])
    let _ := (<- JR.call this "setDataFile_1" #[l_dataFileName])
    pure this

initialize JR.registerClass {
    name := "TransformInfo",
    javaName := "org.allbinary.logic.visual.transform.info.TransformInfo",
    super := "Object",
    interfaces := #["TransformInfoInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abeClientInformation", JV.null), ("isChild", (JV.bool false)), ("name", JV.null), ("storeName", JV.null), ("objectFileName", JV.null), ("anyType", JV.null), ("objectConfigFileName", JV.null), ("objectConfigInterface", JV.null), ("template", JV.null), ("templateFileName", JV.null), ("dataFileName", JV.null), ("data", JV.null)],
    statics := #[],
    methods := #[
        ("override_1", #["HashMap"], false, m_override_1), 
        ("log_0", #[], false, m_log_0), 
        ("setName_1", #["String"], false, m_setName_1), 
        ("setStoreName_1", #["String"], false, m_setStoreName_1), 
        ("getStoreName_0", #[], false, m_getStoreName_0), 
        ("setObject_1", #["Any"], false, m_setObject_1), 
        ("setObjectFile_1", #["String"], false, m_setObjectFile_1), 
        ("setTemplate_1", #["String"], false, m_setTemplate_1), 
        ("setTemplateFile_1", #["String"], false, m_setTemplateFile_1), 
        ("setObjectConfigFileName_1", #["String"], false, m_setObjectConfigFileName_1), 
        ("setObjectConfigFile_1", #["String"], false, m_setObjectConfigFile_1), 
        ("setObjectConfig_1", #["String"], false, m_setObjectConfig_1), 
        ("setDataFile_1", #["String"], false, m_setDataFile_1), 
        ("setData_1", #["String"], false, m_setData_1), 
        ("getName_0", #[], false, m_getName_0), 
        ("getObject_0", #[], false, m_getObject_0), 
        ("getObjectFile_0", #[], false, m_getObjectFile_0), 
        ("getTemplate_0", #[], false, m_getTemplate_0), 
        ("getTemplateFile_0", #[], false, m_getTemplateFile_0), 
        ("getTemplateFilePath_0", #[], false, m_getTemplateFilePath_0), 
        ("getObjectConfigFilePath_0", #[], false, m_getObjectConfigFilePath_0), 
        ("getDataFilePath_0", #[], false, m_getDataFilePath_0), 
        ("getObjectConfigFile_0", #[], false, m_getObjectConfigFile_0), 
        ("getData_0", #[], false, m_getData_0), 
        ("getDataDocument_0", #[], false, m_getDataDocument_0), 
        ("getDataFile_0", #[], false, m_getDataFile_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("setChild_0", #[], false, m_setChild_0), 
        ("isChild_0", #[], false, m_isChild_0), 
        ("getObjectConfigInterface_0", #[], false, m_getObjectConfigInterface_0), 
        ("setObjectConfigInterface_1", #["TransformInfoObjectConfigInterface"], false, m_setObjectConfigInterface_1), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["String"], false, jinit_1), 
        ("jinit_5", #["String", "String", "String", "String", "String"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransformInfo


