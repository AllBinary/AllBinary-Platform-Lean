-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GenericStoreTransformInfoObjectConfig

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_GenericStoreTransformInfoObjectConfig" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_generate_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objectConfigDocument : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "TransformInfo: ")])
        if JR.truth (<- JR.ne (<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) JV.null) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getName_0" #[])])
            pure ()
        else
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "No Owner!?#@")])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil_GenericStoreTransformInfoObjectConfig") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "generate()")])
        pure ()
    let mut l_transformInfoHttpStoreInterface : JV := (<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "getTransformInfoInterface_0" #[])
    let mut l_objectConfigDocumentString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_objectConfigDocument])
    let mut l_replaceHashMap : JV := (<- JR.call this "createReplaceHashMap_2" #[l_transformInfoHttpStoreInterface, l_objectConfigDocumentString])
    return (<- JR.call this "generate_2" #[l_objectConfigDocumentString, l_replaceHashMap])


def m_createReplaceHashMap_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoHttpStoreInterface : JV := (JR.arg jargs 0)
    let mut l_objectConfigDocumentString : JV := (JR.arg jargs 1)
    let mut l_storeName : JV := (<- JR.call l_transformInfoHttpStoreInterface "getStoreName_0" #[])
    let mut l_hashMap : JV := (<- JR.call this "createHashMap_2" #[l_transformInfoHttpStoreInterface, l_objectConfigDocumentString])
    let mut l_transformInfoObjectConfigData : JV := (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.concat (<- JR.getField l_transformInfoObjectConfigData "VARKEY") (<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME")), l_storeName])
    let mut l_pageName : JV := (<- JR.call (<- JR.callStatic "TransformTemplateCustomizerUtil" "getInstance_0" #[]) "getPageNameHack_2" #[(<- JR.call (<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getName_0" #[]), l_storeName])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.concat (<- JR.getField l_transformInfoObjectConfigData "VARKEY") (<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "PARTIAL")), l_pageName])
    return l_hashMap


def m_createHashMap_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoHttpStoreInterface : JV := (JR.arg jargs 0)
    let mut l_objectConfigDocumentString : JV := (JR.arg jargs 1)
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_storeName : JV := (<- JR.call l_transformInfoHttpStoreInterface "getStoreName_0" #[])
    let mut l_propertiesHashMap : JV := (<- JR.call l_transformInfoHttpStoreInterface "getPropertiesHashMap_0" #[])
    let mut l_templateNameOverride : JV := (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[(<- JR.call l_propertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "PARTIAL")])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_GenericStoreTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "TemplateNameOverride: ") l_templateNameOverride), this, (JV.str "generate()")])
        pure ()
    let mut l_templateNameStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_templateNameStringBuffer "append_1" #[l_storeName])
    let _ := (<- JR.call l_templateNameStringBuffer "append_1" #[l_templateNameOverride])
    let _ := (<- JR.call l_templateNameStringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
    let _ := (<- JR.call l_templateNameStringBuffer "append_1" #[(<- JR.getStatic "RootTransformInfoData" "NAME")])
    let mut l_templateNameKey : JV := (<- JR.concat (<- JR.getField (<- JR.callStatic "TransformInfoObjectConfigData" "getInstance_0" #[]) "VARKEY") (<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "OWNER"))
    if JR.truth (<- JR.ne (<- JR.call l_objectConfigDocumentString "indexOf_1" #[l_templateNameKey]) (JV.int (-1))) then
        let mut l_templateInterface : JV := (<- JR.call (<- JR.callStatic "TransformTemplateFactory" "getInstance_0" #[]) "getInstance_4" #[(<- JR.getField this "abeClientInformation"), (<- JR.call l_templateNameStringBuffer "toString_0" #[]), (<- JR.call l_transformInfoHttpStoreInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_transformInfoHttpStoreInterface "getPageContext_0" #[])])
        let mut l_selectedTemplate : JV := (<- JR.call l_templateInterface "getName_0" #[])
        let _ := (<- JR.call l_hashMap "put_2" #[l_templateNameKey, l_selectedTemplate])
        pure ()
    return l_hashMap


def m_generate_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objectConfigDocumentString : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (JR.arg jargs 1)
    let mut l_replace : JV := (<- JR.new "Replace" #[l_hashMap])
    let mut l_newObjectConfigDocument : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_replace "all_1" #[l_objectConfigDocumentString])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_GenericStoreTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "Final ObjectConfig: ") (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_newObjectConfigDocument])), this, (JV.str "generate()")])
        pure ()
    return l_newObjectConfigDocument


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "TransformInfoObjectConfig" this #[l_transformInfoInterface]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "TransformInfoObjectConfig" this #[l_transformInfoInterface, l_document]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    let _ := (<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "setDocument_1" #[(<- JR.call this "generate_1" #[(<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "TransformInfoObjectConfig" this #[l_transformInfoInterface, l_name, l_type]
    let _ <- jfields this
    JR.setField this "abeClientInformation" l_abeClientInformation
    let _ := (<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "setDocument_1" #[(<- JR.call this "generate_1" #[(<- JR.callInherited this "GenericStoreTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "GenericStoreTransformInfoObjectConfig",
    javaName := "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig",
    super := "TransformInfoObjectConfig",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_GenericStoreTransformInfoObjectConfig", JV.null), ("abeClientInformation", JV.null)],
    statics := #[],
    methods := #[
        ("generate_1", #["Document"], false, m_generate_1), 
        ("createReplaceHashMap_2", #["TransformInfoHttp", "String"], false, m_createReplaceHashMap_2), 
        ("createHashMap_2", #["TransformInfoHttp", "String"], false, m_createHashMap_2), 
        ("generate_2", #["String", "HashMap"], false, m_generate_2), 
        ("jinit_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, jinit_2), 
        ("jinit_3", #["AbeClientInformationInterface", "TransformInfoInterface", "Document"], false, jinit_3), 
        ("jinit_4", #["AbeClientInformationInterface", "TransformInfoInterface", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GenericStoreTransformInfoObjectConfig


