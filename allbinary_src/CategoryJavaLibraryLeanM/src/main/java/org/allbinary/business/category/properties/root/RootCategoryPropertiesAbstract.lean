-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties.root
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RootCategoryPropertiesAbstract

def jfields (this : JV) : JM JV := do
    JR.setField this "category" (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ROOTCATEGORY")
    JR.setField this "fileName" (<- JR.concat (<- JR.concat (<- JR.getField this "category") (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")) (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getValue_0" #[])


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "category")


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(JV.str "No Value Allowed")])


def m_setRootFilePath_1_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_setRootFilePath_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(JV.str "No Value Allowed")])


def m_getRootFilePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "Exception" #[(JV.str "No Value Allowed")])


def m_isRealRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "Exception" #[(JV.str "No A Real Root")])


def m_isRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "Exception" #[(JV.str "Root but not implemented")])


def m_getWebAppPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHierarchyInterface : JV := (JR.arg jargs 0)
    throw (<- JR.new "Exception" #[(JV.str "Not Root")])


def m_getPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHierarchyInterface : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "AbPath" "createAbPath_0" #[])


def m_getFileName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "fileName")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_categoryHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "category")])
    return l_categoryHashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_categoryVector "add_1" #[(<- JR.getField this "category")])
    return l_categoryVector


def m_toValidationInfoDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_toValidationInfoNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    return JV.null


def m_validationInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RootCategoryPropertiesAbstract",
    javaName := "org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract",
    super := "Object",
    interfaces := #["RootCategoryPropertiesInterface"],
    isInterface := false,
    fields := #[("category", JV.null), ("fileName", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("setValue_1", #["String"], false, m_setValue_1), 
        ("setRootFilePath_1", #["AbPath"], false, m_setRootFilePath_1_AbPath), 
        ("setRootFilePath_1", #["String"], false, m_setRootFilePath_1_String), 
        ("getRootFilePath_0", #[], false, m_getRootFilePath_0), 
        ("isRealRoot_0", #[], false, m_isRealRoot_0), 
        ("isRoot_0", #[], false, m_isRoot_0), 
        ("getWebAppPath_1", #["CategoryHierarchyInterface"], false, m_getWebAppPath_1), 
        ("getPath_1", #["CategoryHierarchyInterface"], false, m_getPath_1), 
        ("getFileName_0", #[], false, m_getFileName_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RootCategoryPropertiesAbstract


