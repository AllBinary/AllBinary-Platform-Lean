-- Generated Code Do Not Modify
-- package views.compound.objectConfig
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CompoundContextTransformInfoObjectConfig

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CompoundContextTransformInfoObjectConfig" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeName : JV := (<- JR.call (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])
    let mut l_httpTransformInfoInterface : JV := (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "getTransformInfoInterface_0" #[])
    let mut l_templateNameOverride : JV := (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[(<- JR.call (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]) "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "PARTIAL")])])
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_storeName])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_templateNameOverride])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "RootTransformInfoData" "NAME")])
    let mut l_rootComponentInterface : JV := (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getInherited this "CompoundContextTransformInfoObjectConfig" "abeClientInformation"), (<- JR.call l_stringBuffer "toString_0" #[]), (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "getTransformInfoInterface_0" #[])])
    let mut l_viewVector : JV := (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "getTransformDomNodes_0" #[])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_CompoundContextTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "Root View Called with: ") (<- JR.call l_viewVector "size_0" #[])), this, (JV.str "get(transformInfoInterface)")])
        pure ()
    let mut l_rootView : JV := (<- JR.call l_rootComponentInterface "view_0" #[])
    let mut l_startXMLHeader : JV := (JV.str "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[")
    let mut l_endXMLHeader : JV := (JV.str "]]></xsl:text>")
    let mut l_size : JV := (JR.asI (<- JR.call l_viewVector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_objectConfigTransformInfoDomNode : JV := (<- JR.call l_viewVector "get_1" #[l_index])
            let mut l_templateKey : JV := (<- JR.call l_objectConfigTransformInfoDomNode "getReplaceKey_0" #[])
            let mut l_componentInterface : JV := (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getInherited this "CompoundContextTransformInfoObjectConfig" "abeClientInformation"), (<- JR.call (<- JR.call l_objectConfigTransformInfoDomNode "getTransformInfoInterface_0" #[]) "getName_0" #[]), (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "getTransformInfoInterface_0" #[])])
            let mut l_replacementViewString : JV := (<- JR.call l_componentInterface "view_0" #[])
            l_replacementViewString := (<- JR.callStatic "DocumentToNode" "convertDocumentToNodeString_1" #[l_replacementViewString])
            let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_startXMLHeader])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_replacementViewString])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_endXMLHeader])
            let mut l_templateValue : JV := (<- JR.call l_stringBuffer "toString_0" #[])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Replacing: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_templateKey])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " with ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[l_templateValue])
                let _ := (<- JR.call (<- JR.getField this "logUtil_CompoundContextTransformInfoObjectConfig") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "get()")])
                pure ()
            let mut l_replace : JV := (<- JR.new "Replace" #[l_templateKey, l_templateValue])
            l_rootView := (<- JR.call l_replace "all_1" #[l_rootView])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_CompoundContextTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "End: Result of a compound view: ") l_rootView), this, (JV.str "get()")])
        pure ()
    return l_rootView


def m_createInputStream_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_completeTemplateViewBytes : JV := (<- JR.call (<- JR.call this "get_0" #[]) "getBytes_0" #[])
    let mut l_bais : JV := (<- JR.new "ByteArrayInputStream" #[l_completeTemplateViewBytes])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_CompoundContextTransformInfoObjectConfig") "putF_3" #[(<- JR.concat (JV.str "Template: ") (<- JR.call (<- JR.new "String" #[l_completeTemplateViewBytes]) "toString_0" #[])), this, (JV.str "createInputStream()")])
        pure ()
    return l_bais


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GenericStoreTransformInfoObjectConfig" this #[l_abeClientInformation, l_transformInfoInterface]
    let _ <- jfields this
    pure this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_document : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "GenericStoreTransformInfoObjectConfig" this #[l_abeClientInformation, l_transformInfoInterface, l_document]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "setDocument_1" #[(<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "generate_1" #[(<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_transformInfoInterface : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_type : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "GenericStoreTransformInfoObjectConfig" this #[l_abeClientInformation, l_transformInfoInterface, l_name, l_type]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "setDocument_1" #[(<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "generate_1" #[(<- JR.callInherited this "CompoundContextTransformInfoObjectConfig" "toXmlDoc_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "CompoundContextTransformInfoObjectConfig",
    javaName := "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig",
    super := "GenericStoreTransformInfoObjectConfig",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_CompoundContextTransformInfoObjectConfig", JV.null)],
    statics := #[],
    methods := #[
        ("get_0", #[], false, m_get_0), 
        ("createInputStream_0", #[], false, m_createInputStream_0), 
        ("jinit_2", #["AbeClientInformationInterface", "TransformInfoInterface"], false, jinit_2), 
        ("jinit_3", #["AbeClientInformationInterface", "TransformInfoInterface", "Document"], false, jinit_3), 
        ("jinit_4", #["AbeClientInformationInterface", "TransformInfoInterface", "String", "String"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CompoundContextTransformInfoObjectConfig


