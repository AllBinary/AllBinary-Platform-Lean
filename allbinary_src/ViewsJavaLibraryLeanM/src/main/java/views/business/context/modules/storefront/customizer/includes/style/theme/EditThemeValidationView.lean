-- Generated Code Do Not Modify
-- package views.business.context.modules.storefront.customizer.includes.style.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EditThemeValidationView

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_EditThemeValidationView" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        let mut l_categoryFactoryInterface : JV := (<- JR.new "StoreThemeCategoryFactory" #[(<- JR.call this "getTransformInfoInterface_0" #[])])
        let mut l_categoryLoaderInterface : JV := (<- JR.callStatic "CategoryLoaderFactory" "getInstance_1" #[l_categoryFactoryInterface])
        let mut l_rootStoreThemeCategoryInterface : JV := (<- JR.call l_categoryFactoryInterface "getRootInstance_0" #[])
        let mut l_storeThemeCategoryInterface : JV := (<- JR.call l_categoryLoaderInterface "getAll_1" #[l_rootStoreThemeCategoryInterface])
        JR.setInherited this "EditThemeValidationView" "validationInterface" (<- JR.new "StoreThemeCategoryPathValidationView" #[l_storeThemeCategoryInterface])
        l_isValid := (<- JR.call (<- JR.getInherited this "EditThemeValidationView" "validationInterface") "isValid_0" #[])
        let mut l_domNodeInterface : JV := (<- JR.getInherited this "EditThemeValidationView" "validationInterface")
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
        let _ := (<- JR.call l_document "appendChild_1" #[(<- JR.call l_domNodeInterface "toXmlNode_1" #[l_document])])
        let mut l_documentString : JV := (<- JR.callStatic "XmlDocumentHelper" "toString_1" #[l_document])
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_EditThemeValidationView") "putF_3" #[(<- JR.concat (JV.str "Setting Data: ") l_documentString), this, (<- JR.getField (<- JR.getInherited this "EditThemeValidationView" "commonStrings") "CONSTRUCTOR")])
            pure ()
        let _ := (<- JR.call (<- JR.call this "getTransformInfoInterface_0" #[]) "setData_1" #[l_documentString])
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditThemeValidationView") "put_4" #[(JV.str "Failed to validate"), this, (<- JR.getField (<- JR.getInherited this "EditThemeValidationView" "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getInherited this "EditThemeValidationView" "validationInterface") "validationInfo_0" #[])])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_EditThemeValidationView") "put_4" #[(JV.str "Failed to generate validation error info"), this, (JV.str "validationInfo()"), l_e])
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


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callSuper "ThemeCustomizerView" this "getTransformInfoInterface_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "ThemeCustomizerView" this #[l_transformInfoInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EditThemeValidationView",
    javaName := "views.business.context.modules.storefront.customizer.includes.style.theme.EditThemeValidationView",
    super := "ThemeCustomizerView",
    interfaces := #["ValidationComponentInterface"],
    isInterface := false,
    fields := #[("logUtil_EditThemeValidationView", JV.null)],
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

end jclass_EditThemeValidationView


