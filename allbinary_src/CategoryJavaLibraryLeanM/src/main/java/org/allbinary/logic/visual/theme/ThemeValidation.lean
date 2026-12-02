-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ThemeValidation

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryFactoryInterface : JV := (<- JR.new "StoreThemeCategoryFactory" #[(<- JR.call this "getTransformInfoInterface_0" #[])])
    let mut l_categoryLoaderInterface : JV := (<- JR.callStatic "CategoryLoaderFactory" "getInstance_1" #[l_categoryFactoryInterface])
    let mut l_rootStoreThemeCategoryInterface : JV := (<- JR.call l_categoryFactoryInterface "getRootInstance_0" #[])
    let _ := (<- JR.call this "init_1" #[l_rootStoreThemeCategoryInterface])
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeThemeCategoryInterface : JV := (JR.arg jargs 0)
    JR.setField this "fileAbPath" (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call (<- JR.call l_storeThemeCategoryInterface "getRootFilePath_0" #[]) "toString_0" #[]) (<- JR.call (<- JR.getField this "categoryAbPath") "toString_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    JR.setField this "webAppAbPath" (<- JR.call l_storeThemeCategoryInterface "getWebAppPath_0" #[])
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformInfoInterface")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "themeName")


def m_getPreviewImageName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "themePreviewImageName")


def m_getPreviewImagePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.call (<- JR.getField this "webAppAbPath") "toString_0" #[]) (<- JR.call (<- JR.getField this "categoryAbPath") "toString_0" #[]))


def m_getPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "categoryAbPath") "toString_0" #[])


def m_getCssStyleValidation_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getField this "styleValidationInterface") JV.null) then
        let mut l_cssStyleFileAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call (<- JR.getField this "fileAbPath") "toString_0" #[]), (<- JR.concat (<- JR.concat (<- JR.getField this "themeName") (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")) (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"))])
        let mut l_cryptFileReader : JV := (<- JR.new "CryptFileReader" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")])
        let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_1" #[(<- JR.call l_cryptFileReader "get_1" #[l_cssStyleFileAbPath])])
        JR.setField this "styleValidationInterface" (<- JR.new "CssStyleValidation" #[l_document])
        pure ()
    return (<- JR.getField this "styleValidationInterface")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_isValid : JV := (JV.bool true)
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID")])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.call (<- JR.getField this "categoryAbPath") "toString_0" #[]), (<- JR.getStatic "AbSqlData" "MINSTRING"), (<- JR.getStatic "AbSqlData" "MAXSTRING")])) then
            l_isValid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.getField this "themeName"), (<- JR.getStatic "AbSqlData" "MINSTRING"), (<- JR.getStatic "AbSqlData" "MAXSTRING")])) then
            l_isValid := (JV.bool false)
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.call (<- JR.call this "getCssStyleValidation_0" #[]) "isValid_0" #[]) "booleanValue_0" #[])) then
            l_isValid := (JV.bool false)
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "End: ") l_isValid), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID")])
            pure ()
        return l_isValid
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Failed to validate form"), this, (<- JR.getField (<- JR.getField this "commonStrings") "IS_VALID"), l_e])
                pure ()
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Theme Validation Error")])
        return (<- JR.call l_stringBuffer "toString_0" #[])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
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


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getName_0" #[])


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call this "getName_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call this "getPath_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call this "getPreviewImageName_0" #[])])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.call this "getPreviewImagePath_0" #[])])
    return l_vector


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_themeData : JV := (<- JR.callStatic "ThemeData" "getInstance_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_themeData "NAME"), (<- JR.call this "getName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_themeData "PATH"), (<- JR.call this "getPath_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_themeData "PREVIEW_IMAGE_NAME"), (<- JR.call this "getPreviewImageName_0" #[])])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_themeData "PREVIEW_IMAGE_PATH"), (<- JR.call this "getPreviewImagePath_0" #[])])
    return l_hashMap


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_node : JV := (<- JR.callStatic "ModDomHelper" "createNameValueNodes_3" #[l_document, (<- JR.getField (<- JR.callStatic "ThemeData" "getInstance_0" #[]) "NAME"), (<- JR.call this "toHashMap_0" #[])])
    let mut l_domNodeInterface : JV := (<- JR.call this "getCssStyleValidation_0" #[])
    let _ := (<- JR.call l_node "appendChild_1" #[(<- JR.call l_domNodeInterface "toXmlNode_1" #[l_document])])
    return l_node


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_cssStyleValidation : JV := (JR.arg jargs 1)
    let mut l_categoryThemePath : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
    let mut l_pathUtil : JV := (<- JR.callStatic "PathUtil" "getInstance_0" #[])
    JR.setField this "categoryAbPath" (<- JR.call l_pathUtil "removeNameFromPath_1" #[l_categoryThemePath])
    JR.setField this "themeName" (<- JR.call l_pathData "getNameFromPath_1" #[l_categoryThemePath])
    JR.setField this "styleValidationInterface" l_cssStyleValidation
    let _ := (<- JR.call this "init_0" #[])
    pure this


def jinit_2_TransformInfoInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_hashMap : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    let mut l_categoryThemeAbPath : JV := (<- JR.new "AbPath" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.callStatic "ThemeData" "getInstance_0" #[]) "PATH")]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
    let mut l_pathUtil : JV := (<- JR.callStatic "PathUtil" "getInstance_0" #[])
    JR.setField this "categoryAbPath" (<- JR.call l_pathUtil "removeNameFromPath_1" #[(<- JR.call l_categoryThemeAbPath "toString_0" #[])])
    JR.setField this "themeName" (<- JR.call l_pathData "getNameFromPath_1" #[(<- JR.call l_categoryThemeAbPath "toString_0" #[])])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEW")]) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "CategoryThemePath: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_categoryThemeAbPath "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " & CategoryPath: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.getField this "categoryAbPath") "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " & ThemeName: ")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "themeName")])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Http Request Constructor"), this, (<- JR.call l_stringBuffer "toString_0" #[])])
        pure ()
    let _ := (<- JR.call this "init_0" #[])
    pure this


def jinit_2_StoreThemeCategoryInterface_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_storeThemeCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" (<- JR.call l_storeThemeCategoryInterface "getTransformInfoInterface_0" #[])
    JR.setField this "categoryAbPath" (<- JR.call l_storeThemeCategoryInterface "getPath_0" #[])
    let mut l_themeNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "ThemeData" "getInstance_0" #[]) "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_valueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_themeNameNode "getChildNodes_0" #[])])
    JR.setField this "themeName" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_valueNode])
    let mut l_previewImageNameNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "ThemeData" "getInstance_0" #[]) "PREVIEW_IMAGE_NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_previewImageNameValueNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getStatic "DomData" "VALUE"), (<- JR.call l_previewImageNameNode "getChildNodes_0" #[])])
    JR.setField this "themePreviewImageName" (<- JR.callStatic "DomNodeHelper" "getTextNodeValue_1" #[l_previewImageNameValueNode])
    JR.setField this "webAppAbPath" (<- JR.call l_storeThemeCategoryInterface "getWebAppPath_0" #[])
    let _ := (<- JR.call this "init_1" #[l_storeThemeCategoryInterface])
    pure this

initialize JR.registerClass {
    name := "ThemeValidation",
    javaName := "org.allbinary.logic.visual.theme.ThemeValidation",
    super := "Object",
    interfaces := #["ThemeInterface", "ValidationInterface", "DomNodeInterface", "CompositeTransformInfoInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("transformInfoInterface", JV.null), ("styleValidationInterface", JV.null), ("themeName", JV.null), ("themePreviewImageName", JV.null), ("webAppAbPath", JV.null), ("categoryAbPath", JV.null), ("fileAbPath", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("init_1", #["StoreThemeCategoryInterface"], false, m_init_1), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getPreviewImageName_0", #[], false, m_getPreviewImageName_0), 
        ("getPreviewImagePath_0", #[], false, m_getPreviewImagePath_0), 
        ("getPath_0", #[], false, m_getPath_0), 
        ("getCssStyleValidation_0", #[], false, m_getCssStyleValidation_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_3", #["TransformInfoInterface", "CssStyleValidation", "String"], false, jinit_3), 
        ("jinit_2", #["TransformInfoInterface", "HashMap"], false, jinit_2_TransformInfoInterface_HashMap), 
        ("jinit_2", #["StoreThemeCategoryInterface", "Node"], false, jinit_2_StoreThemeCategoryInterface_Node)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ThemeValidation


