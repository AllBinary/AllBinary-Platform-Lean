-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.generic.page
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PageValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_PageValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "putF_3" #[(<- JR.getField (<- JR.getInherited this "PageValidationView" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "PageValidationView" "commonStrings") "IS_VALID")])
            pure ()
        let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
        let mut l_pageObjectConfigInterface : JV := (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[])
        let mut l_allViewsToBeModifiedVector : JV := (<- JR.call l_pageObjectConfigInterface "getGroupTransforms_0" #[])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "putF_3" #[(<- JR.concat (JV.str "Views To Be Modified: ") (<- JR.call l_allViewsToBeModifiedVector "size_0" #[])), this, (JV.str "get(transformInfoInterface)")])
            pure ()
        let mut l_size : JV := (JR.asI (<- JR.call l_allViewsToBeModifiedVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_transformInfoInterface : JV := (<- JR.call l_allViewsToBeModifiedVector "get_1" #[l_index])
                let mut l_viewNameOfViewToBeModified : JV := (<- JR.call l_transformInfoInterface "getName_0" #[])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getName_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is modifying view: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewNameOfViewToBeModified])
                    let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "insert()")])
                    pure ()
                let mut l_httpTransformInfoInterface : JV := (<- JR.call this "getTransformInfoInterface_0" #[])
                let mut l_specifiedTransformInfoInterface : JV := (<- JR.call l_transformInfoEntityInterface "get_3" #[l_viewNameOfViewToBeModified, (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getName_0" #[])])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is adding data to view: ")])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewNameOfViewToBeModified])
                    let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "insert()")])
                    pure ()
                let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
                let mut l_title : JV := (<- JR.call (<- JR.call l_specifiedTransformInfoInterface "getName_0" #[]) "substring_1" #[(<- JR.call (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]) "length_0" #[])])
                if JR.truth (<- JR.eq (<- JR.call l_title "compareTo_1" #[(JV.str "index")]) (JV.int 0)) then
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT"), (<- JR.concat (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]) (JV.str " - Home Page"))])
                    pure ()
                else
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT"), (<- JR.concat (<- JR.concat (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]) (JV.str " -")) l_title)])
                    pure ()
                let mut l_pageValidation : JV := (<- JR.new "PageValidation" #[l_hashMap])
                if JR.truth (<- JR.eq (<- JR.call l_pageValidation "isValid_0" #[]) (JV.bool false)) then
                    l_isValid := (JV.bool false)
                    pure ()
                if JR.truth (<- JR.eq l_isValid (JV.bool true)) then
                    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
                    let _ := (<- JR.call l_document "appendChild_1" #[(<- JR.call l_pageValidation "toXmlNode_1" #[l_document])])
                    let mut l_documentString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
                        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_viewNameOfViewToBeModified])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " is changing data in ")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call l_specifiedTransformInfoInterface "getDataFilePath_0" #[]) "toString_0" #[])])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " to the following data:\n")])
                        let _ := (<- JR.call l_stringBuffer "append_1" #[l_documentString])
                        let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "PageValidationView" "commonStrings") "IS_VALID")])
                        pure ()
                    let _ := (<- JR.call (<- JR.callStatic "CustomizerUtil" "getInstance_0" #[]) "write_2" #[l_specifiedTransformInfoInterface, l_documentString])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "PageValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let mut l_transformInfoEntityInterface : JV := (<- JR.callStatic "TransformInfoEntityBuilder" "getInstance_0" #[])
        let mut l_objectConfig : JV := (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getObjectConfigInterface_0" #[])
        let mut l_httpTransformInfoInterface : JV := (<- JR.call this "getTransformInfoInterface_0" #[])
        let mut l_allViewsToBeModifiedVector : JV := (<- JR.call l_objectConfig "getGroupTransforms_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_allViewsToBeModifiedVector "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let mut l_transformInfoInterface : JV := (<- JR.call l_allViewsToBeModifiedVector "get_1" #[l_index])
                let mut l_viewNameOfViewToBeModified : JV := (<- JR.call l_transformInfoInterface "getName_0" #[])
                let mut l_specifiedTransformInfoInterface : JV := (<- JR.call l_transformInfoEntityInterface "get_3" #[l_viewNameOfViewToBeModified, (<- JR.call l_httpTransformInfoInterface "getPropertiesHashMap_0" #[]), (<- JR.call l_httpTransformInfoInterface "getPageContext_0" #[])])
                let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
                let mut l_title : JV := (<- JR.call (<- JR.call l_specifiedTransformInfoInterface "getName_0" #[]) "substring_1" #[(<- JR.call (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]) "length_0" #[])])
                if JR.truth (<- JR.eq (<- JR.call l_title "compareTo_1" #[(JV.str "index")]) (JV.int 0)) then
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT"), (<- JR.concat (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]) (JV.str " - Home Page"))])
                    pure ()
                else
                    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "TitleData" "getInstance_0" #[]) "TEXT"), (<- JR.concat (<- JR.concat (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "getStoreName_0" #[]) (JV.str " -")) l_title)])
                    pure ()
                let mut l_pageValidation : JV := (<- JR.new "PageValidation" #[l_hashMap])
                if JR.truth (<- JR.eq (<- JR.call l_pageValidation "isValid_0" #[]) (JV.bool false)) then
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (JV.str "TransformInfo Name for PageValidation:") (<- JR.call l_specifiedTransformInfoInterface "getName_0" #[]))])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (JV.str "PageValidation:") l_hashMap)])
                    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.concat (JV.str "PageValidation Info:") (<- JR.call l_pageValidation "validationInfo_0" #[]))])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
                pure ()
            return (JV.str "An auto generated page name was invalid.")
        else
            throw jex1
    pure JV.null


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "PageView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "PageView" this #[l_transformInfoInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_PageValidationView") "putF_3" #[(<- JR.concat (JV.str "View Name: ") (<- JR.call l_transformInfoInterface "getName_0" #[])), this, (JV.str "PageViewValidation()")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "PageValidationView",
    javaName := "views.business.context.modules.storefront.customizer.generic.page.PageValidationView",
    super := "PageView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_PageValidationView", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PageValidationView


