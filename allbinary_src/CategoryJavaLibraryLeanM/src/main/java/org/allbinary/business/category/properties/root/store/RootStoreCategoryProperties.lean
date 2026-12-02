-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties.root.store
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RootStoreCategoryProperties

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "pathData" (<- JR.callStatic "AbPathData" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoHttpStoreInterface : JV := (<- JR.getField this "transformInfoInterface")
    let mut l_storeFrontInterface : JV := (<- JR.callStatic "StoreFrontFactory" "getInstance_1" #[(<- JR.call l_transformInfoHttpStoreInterface "getStoreName_0" #[])])
    let mut l_postPath : JV := (<- JR.concat (<- JR.call l_storeFrontInterface "getCurrentHostNamePath_0" #[]) (<- JR.call l_storeFrontInterface "getCategoryPath_0" #[]))
    let mut l_httpServletRequest : JV := (<- JR.call (<- JR.call l_transformInfoHttpStoreInterface "getPageContext_0" #[]) "getRequest_0" #[])
    JR.setField this "webAppAbPath" (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call l_httpServletRequest "getContextPath_0" #[]) l_postPath), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    let _ := (<- JR.call this "setRootFilePath_1" #[(<- JR.new "AbPath" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getMainPath_0" #[]) l_postPath), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])])
    pure JV.null


def m_isRealRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isRealRoot")


def m_isRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getValue_0" #[])


def m_setPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    JR.setField this "abPath" l_path
    pure JV.null


def m_setRootFilePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "fileAbPath" l_value
    pure JV.null


def m_getRootFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "fileAbPath")


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "category")


def m_getWebAppPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "webAppAbPath")


def m_getPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHierarchyInterface : JV := (JR.arg jargs 0)
    return (<- JR.getField this "abPath")


def m_getFileName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.concat (<- JR.call this "getValue_0" #[]) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")) (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"))


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "category" l_value
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_categoryHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), (<- JR.call this "getValue_0" #[])])
    return l_categoryHashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_categoryVector "add_1" #[(<- JR.call this "getValue_0" #[])])
    return l_categoryVector


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_log_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "filePath = ")]) "append_1" #[(<- JR.call (<- JR.getField this "fileAbPath") "toString_0" #[])]) "append_1" #[(JV.str "\npath = ")]) "append_1" #[(<- JR.call (<- JR.getField this "abPath") "toString_0" #[])]) "append_1" #[(JV.str "\ncategory = ")]) "append_1" #[(<- JR.getField this "category")]) "toString_0" #[]), this, (JV.str "log()")])
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "abPath" (<- JR.callStatic "AbPath" "createAbPath_0" #[])
    JR.setField this "category" (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ROOTCATEGORY")
    JR.setField this "isRealRoot" (JV.bool true)
    let _ := (<- JR.call this "initPath_0" #[])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_2_TransformInfoInterface_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_categoryAbPath : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "abPath" l_categoryAbPath
    JR.setField this "category" (<- JR.call (<- JR.getField this "pathData") "getNameFromPath_1" #[(<- JR.call l_categoryAbPath "toString_0" #[])])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "category")]) then
        JR.setField this "isRealRoot" (JV.bool true)
        JR.setField this "category" (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ROOTCATEGORY")
        pure ()
    let _ := (<- JR.call this "initPath_0" #[])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_2_TransformInfoInterface_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    let mut l_categoryPath : JV := (<- JR.callStatic "CategoryUtil" "getNameFromNode_1" #[l_node])
    JR.setField this "abPath" (<- JR.new "AbPath" #[l_categoryPath, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    JR.setField this "category" (<- JR.call (<- JR.getField this "pathData") "getNameFromPath_1" #[l_categoryPath])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "category")]) then
        JR.setField this "isRealRoot" (JV.bool true)
        JR.setField this "category" (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ROOTCATEGORY")
        pure ()
    let _ := (<- JR.call this "initPath_0" #[])
    let _ := (<- JR.call this "log_0" #[])
    pure this


def jinit_2_TransformInfoInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    let mut l_categoryPath : JV := (<- JR.new "String" #[(<- JR.call l_categoryPropertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")])])
    JR.setField this "abPath" (<- JR.new "AbPath" #[l_categoryPath, (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    JR.setField this "category" (<- JR.call (<- JR.getField this "pathData") "getNameFromPath_1" #[l_categoryPath])
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[(<- JR.getField this "category")]) then
        JR.setField this "isRealRoot" (JV.bool true)
        JR.setField this "category" (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ROOTCATEGORY")
        pure ()
    let _ := (<- JR.call this "initPath_0" #[])
    let _ := (<- JR.call this "log_0" #[])
    pure this

initialize JR.registerClass {
    name := "RootStoreCategoryProperties",
    javaName := "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties",
    super := "Object",
    interfaces := #["RootCategoryPropertiesInterface", "CategoryPropertiesInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("pathData", JV.null), ("fileAbPath", JV.null), ("abPath", JV.null), ("category", JV.null), ("isRealRoot", (JV.bool false)), ("webAppAbPath", JV.null), ("transformInfoInterface", JV.null)],
    statics := #[],
    methods := #[
        ("initPath_0", #[], false, m_initPath_0), 
        ("isRealRoot_0", #[], false, m_isRealRoot_0), 
        ("isRoot_0", #[], false, m_isRoot_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("setPath_1", #["AbPath"], false, m_setPath_1), 
        ("setRootFilePath_1", #["AbPath"], false, m_setRootFilePath_1), 
        ("getRootFilePath_0", #[], false, m_getRootFilePath_0), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("getWebAppPath_0", #[], false, m_getWebAppPath_0), 
        ("getPath_1", #["CategoryHierarchyInterface"], false, m_getPath_1), 
        ("getFileName_0", #[], false, m_getFileName_0), 
        ("setValue_1", #["String"], false, m_setValue_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("log_0", #[], false, m_log_0), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1), 
        ("jinit_2", #["TransformInfoInterface", "AbPath"], false, jinit_2_TransformInfoInterface_AbPath), 
        ("jinit_2", #["TransformInfoInterface", "Node"], false, jinit_2_TransformInfoInterface_Node), 
        ("jinit_2", #["TransformInfoInterface", "HashMap"], false, jinit_2_TransformInfoInterface_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RootStoreCategoryProperties


