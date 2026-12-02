-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig.generator
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFileGenerator

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings_StoreFileGenerator" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_input : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processing"), this, (<- JR.getField (<- JR.getField this "commonStrings_StoreFileGenerator") "PROCESS")])
        pure ()
    if JR.truth (JR.not (<- JR.call (<- JR.getField this "file") "exists_0" #[])) then
        let _ := (<- JR.call (<- JR.getField this "file") "createNewFile_0" #[])
        pure ()
    if JR.truth (<- JR.call (<- JR.getField this "file") "exists_0" #[]) then
        let mut l_inputStream : JV := (<- JR.new "ByteArrayInputStream" #[(<- JR.call l_input "getBytes_0" #[])])
        let _ := (<- JR.call (<- JR.callStatic "FileUtil" "getInstance_0" #[]) "write_2" #[l_inputStream, (<- JR.getField this "file")])
        pure ()
    else
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Could Not Create: ") (<- JR.call (<- JR.getField this "fileAbPath") "toString_0" #[]))])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Processed"), this, (<- JR.getField (<- JR.getField this "commonStrings_StoreFileGenerator") "PROCESS")])
        pure ()
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "TransformInfoObjectConfigGenerator" this #[]
    let _ <- jfields this
    let mut l_httpTransformInfoInterface : JV := l_transformInfoInterface
    let mut l_weblisketSession : JV := (<- JR.new "WeblisketSession" #[(<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_weblisketSession "getStoreName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    let mut l_abPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_fileName : JV := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "FILE")])
    let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
    if JR.truth (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_fileName]) then
        let mut l_transformInfoHttpStoreInterface : JV := l_transformInfoInterface
        l_fileName := (<- JR.call (<- JR.call l_transformInfoInterface "getName_0" #[]) "substring_1" #[(<- JR.add (<- JR.call (<- JR.call l_transformInfoHttpStoreInterface "getStoreName_0" #[]) "length_0" #[]) (JV.int 1))])
        let mut l_outputMappingHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_outputMappingHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "PREVIEW"), (JV.str "Preview")])
        let _ := (<- JR.call l_outputMappingHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TransformInfosData" "getInstance_0" #[]) "SMALL_PREVIEW"), (JV.str "SmallPreview")])
        let _ := (<- JR.call l_outputMappingHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_replace : JV := (<- JR.new "Replace" #[l_outputMappingHashMap])
        l_fileName := (<- JR.call l_replace "all_1" #[l_fileName])
        pure ()
    if JR.truth (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_fileName]) then
        throw (<- JR.new "Exception" #[(JV.str "TransformInfoObjectConfigGenerator FileName Not Specified")])
    let mut l_tempOutput : JV := (<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "NAME")])
    if JR.truth (<- JR.call l_stringValidationUtil "isEmpty_1" #[l_tempOutput]) then
        l_tempOutput := (<- JR.getField (<- JR.callStatic "InputOutputTypeData" "getInstance_0" #[]) "DEFAULT")
        pure ()
    JR.setField this "output" l_tempOutput
    if JR.truth (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.getField this "output")]) then
        throw (<- JR.new "Exception" #[(JV.str "TransformInfoObjectConfigGenerator Output=extension Not Specified")])
    l_stringBuffer := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_fileName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "output")])
    l_abPath := (<- JR.new "AbPath" #[(<- JR.call l_abPath "toString_0" #[]), (<- JR.call l_stringBuffer "toString_0" #[])])
    JR.setField this "fileAbPath" l_abPath
    JR.setField this "file" (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.getField this "fileAbPath")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "File: ") (<- JR.call (<- JR.getField this "fileAbPath") "toString_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings_StoreFileGenerator") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "StoreFileGenerator",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator",
    super := "TransformInfoObjectConfigGenerator",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings_StoreFileGenerator", JV.null), ("output", JV.null), ("fileAbPath", JV.null), ("file", JV.null)],
    statics := #[],
    methods := #[
        ("process_1", #["String"], false, m_process_1), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFileGenerator


