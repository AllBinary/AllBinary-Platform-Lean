-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.template
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InsertCustomizerValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_InsertCustomizerValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "putF_3" #[(JV.str "Started Validation"), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "viewName")]) then
            l_isValid := (JV.bool false)
            pure ()
        else
            let mut l_objectConfig : JV := (<- JR.new "NoTemplateTransformInfoObjectConfig" #[(<- JR.call this "getTransformInfoInterface_0" #[]), (<- JR.call (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[]) "toXmlDoc_0" #[])])
            let mut l_componentVector : JV := (<- JR.call l_objectConfig "getGroupTransforms_0" #[])
            let mut l_size : JV := (JR.asI (<- JR.call l_componentVector "size_0" #[]))
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Pointing ")])
                let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call l_componentVector "size_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Components")])
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "IS_VALID")])
                pure ()
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_transformInfo : JV := (<- JR.call l_componentVector "get_1" #[l_index])
                    let mut l_transformInfoName : JV := (<- JR.call l_transformInfo "getName_0" #[])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "putF_3" #[(<- JR.concat (JV.str "Setting Template Component with ViewName: ") l_transformInfoName), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "IS_VALID")])
                        pure ()
                    let mut l_componentInterface : JV := (<- JR.call (<- JR.callStatic "TransformFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getInherited this "InsertCustomizerValidationView" "abeClientInformation"), l_transformInfoName, (<- JR.call this "getTransformInfoInterface_0" #[])])
                    let mut l_templateViewObjectConfig : JV := (<- JR.new "InsertTemplateCustomizerTransformInfoObjectConfig" #[(<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]), (<- JR.call (<- JR.call (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[]) "toXmlDoc_0" #[])])
                    let mut l_storeName : JV := (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[])
                    let mut l_endIndex : JV := (JR.asI (<- JR.add (<- JR.call (<- JR.getField this "viewName") "indexOf_1" #[l_storeName]) (<- JR.call l_storeName "length_0" #[])))
                    let mut l_storePrepend : JV := (<- JR.call (<- JR.getField this "viewName") "substring_2" #[(JV.int 0), l_endIndex])
                    let mut l_viewNamePostfix : JV := (<- JR.call (<- JR.getField this "viewName") "substring_2" #[l_endIndex, (<- JR.call (<- JR.getField this "viewName") "length_0" #[])])
                    let mut l_newViewNameStringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[l_storePrepend])
                    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
                    let mut l_transformInfosData : JV := (<- JR.callStatic "TransformInfosData" "getInstance_0" #[])
                    if JR.truth (<- JR.ge (<- JR.call l_transformInfoName "indexOf_1" #[(<- JR.getField l_transformInfosData "SMALL_PREVIEW")]) (JV.int 0)) then
                        let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
                        let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getField l_transformInfosData "SMALL_PREVIEW")])
                        pure ()
                    else
                        if JR.truth (<- JR.ge (<- JR.call l_transformInfoName "indexOf_1" #[(<- JR.getField l_transformInfosData "PREVIEW")]) (JV.int 0)) then
                            let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
                            let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getField l_transformInfosData "PREVIEW")])
                            pure ()
                    let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
                    let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[l_viewNamePostfix])
                    if JR.truth (<- JR.ge (<- JR.call l_transformInfoName "indexOf_1" #[(<- JR.getStatic "GeneratorTransformInfoData" "NAME")]) (JV.int 0)) then
                        let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getField l_commonSeps "SPACE")])
                        let _ := (<- JR.call l_newViewNameStringBuffer "append_1" #[(<- JR.getStatic "GeneratorTransformInfoData" "NAME")])
                        pure ()
                    let mut l_newViewName : JV := (<- JR.call l_newViewNameStringBuffer "toString_0" #[])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Template Component: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_transformInfoName])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\n Now Pointing To View Name: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_newViewName])
                        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "IS_VALID")])
                        pure ()
                    let _ := (<- JR.call l_templateViewObjectConfig "set_1" #[l_newViewName])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Template Component: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_transformInfoName])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "\n with ObjectConfig: ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_templateViewObjectConfig "toString_0" #[])])
                        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "IS_VALID")])
                        pure ()
                    let _ := (<- JR.call (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]) "setObjectConfigInterface_1" #[l_templateViewObjectConfig])
                    let mut l_updatedTransformInfoHashMap : JV := (<- JR.call (<- JR.call l_componentInterface "getTransformInfoInterface_0" #[]) "toHashMap_0" #[])
                    let _ := (<- JR.call (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[]) "update_1" #[l_updatedTransformInfoHashMap])
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Error: Template Name Is Empty.")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "Error Getting Validation Info")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "ValidationOnlyTempUtil" "getInstance_0" #[]) "view_1" #[this])


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "HttpStoreComponentView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HttpStoreComponentView" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_InsertCustomizerValidationView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (<- JR.getField (<- JR.getInherited this "InsertCustomizerValidationView" "commonStrings") "CONSTRUCTOR")])
        pure ()
    let mut l_requestHashMap : JV := (<- JR.call (<- JR.new "RequestParams" #[(<- JR.callInherited this "InsertCustomizerValidationView" "getPageContext_0" #[])]) "toHashMap_0" #[])
    JR.setField this "viewName" (<- JR.call l_requestHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "TransformInfoData" "getInstance_0" #[]) "NAME")])
    pure this

initialize JR.registerClass {
    name := "InsertCustomizerValidationView",
    javaName := "views.business.context.modules.storefront.customizer.template.InsertCustomizerValidationView",
    super := "HttpStoreComponentView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_InsertCustomizerValidationView", JV.null), ("viewName", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("view_0", #[], false, m_view_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InsertCustomizerValidationView


