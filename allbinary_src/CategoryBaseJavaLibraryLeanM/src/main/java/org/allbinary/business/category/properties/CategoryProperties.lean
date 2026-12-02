-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryProperties

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isRealRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_isRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call this "getValue_0" #[])


def m_getValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "category")


def m_getPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHierarchyInterface : JV := (JR.arg jargs 0)
    let mut l_abPathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
    let mut l_pathStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_nextParentCategoryInterface : JV := (<- JR.call l_categoryHierarchyInterface "getParent_0" #[])
    if JR.truth (<- JR.ne this (<- JR.call l_nextParentCategoryInterface "getProperties_0" #[])) then
        let mut l_depthIndex : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.ne l_nextParentCategoryInterface JV.null)) then break
            if JR.truth (<- JR.call (<- JR.call l_nextParentCategoryInterface "getProperties_0" #[]) "isRealRoot_0" #[]) then
                break
            if JR.truth (<- JR.call (<- JR.call l_nextParentCategoryInterface "getProperties_0" #[]) "isRoot_0" #[]) then
                let _ := (<- JR.call l_list "addAt_2" #[(JV.int 0), (<- JR.call (<- JR.call l_nextParentCategoryInterface "getPath_0" #[]) "toString_0" #[])])
                pure ()
            else
                let _ := (<- JR.call l_pathStringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_pathStringBuffer "length_0" #[])])
                let _ := (<- JR.call l_list "addAt_2" #[(JV.int 0), (<- JR.call (<- JR.call (<- JR.call l_pathStringBuffer "append_1" #[(<- JR.getField l_abPathData "SEPARATOR")]) "append_1" #[(<- JR.call (<- JR.call l_nextParentCategoryInterface "getProperties_0" #[]) "getValue_0" #[])]) "toString_0" #[])])
                pure ()
            if JR.truth (<- JR.eq l_nextParentCategoryInterface (<- JR.call (<- JR.call l_nextParentCategoryInterface "getHierarchy_0" #[]) "getParent_0" #[])) then
                break
            l_nextParentCategoryInterface := (<- JR.call (<- JR.call l_nextParentCategoryInterface "getHierarchy_0" #[]) "getParent_0" #[])
            l_depthIndex := (JR.inc l_depthIndex)
            if JR.truth (<- JR.gt l_depthIndex (<- JR.getStatic "CategoryProperties" "MAXDEPTH")) then
                throw (<- JR.new "Exception" #[(JV.str "Probably Major Error")])
            pure ()
        pure ()
    let _ := (<- JR.call l_pathStringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_pathStringBuffer "length_0" #[])])
    let _ := (<- JR.call (<- JR.call l_pathStringBuffer "append_1" #[(<- JR.getField l_abPathData "SEPARATOR")]) "append_1" #[(<- JR.call this "getValue_0" #[])])
    let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call l_pathStringBuffer "append_1" #[(<- JR.call l_list "get_1" #[l_index])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_pathStringBuffer "append_1" #[(<- JR.getField l_abPathData "SEPARATOR")])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "path = ") (<- JR.call l_pathStringBuffer "toString_0" #[])), this, (JV.str "getPath")])
        pure ()
    return (<- JR.new "AbPath" #[(<- JR.call l_pathStringBuffer "toString_0" #[]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])


def m_getFileName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.concat (<- JR.concat (<- JR.call this "getValue_0" #[]) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")) (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"))


def m_getWebAppPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "Exception" #[(JV.str "Not Root")])


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "category" l_value
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_returnBoolean : JV := (JV.bool false)
    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isValidRequired_3" #[(<- JR.getField this "category"), (JV.int 1), (<- JR.getStatic "AbSqlData" "MAXSTRING")]) then
        l_returnBoolean := (JV.bool true)
        pure ()
    return l_returnBoolean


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


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "category" l_name
    pure this


def jinit_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "category" (<- JR.callStatic "CategoryUtil" "getNameFromNode_1" #[l_node])
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "category" (<- JR.new "String" #[(<- JR.call l_categoryPropertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")])])
    pure this

initialize JR.registerClass {
    name := "CategoryProperties",
    javaName := "org.allbinary.business.category.properties.CategoryProperties",
    super := "Object",
    interfaces := #["CategoryPropertiesInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("category", JV.null)],
    statics := #[("MAXDEPTH", (JR.asI (JV.int 100)))],
    methods := #[
        ("isRealRoot_0", #[], false, m_isRealRoot_0), 
        ("isRoot_0", #[], false, m_isRoot_0), 
        ("getKey_0", #[], false, m_getKey_0), 
        ("getValue_0", #[], false, m_getValue_0), 
        ("getPath_1", #["CategoryHierarchyInterface"], false, m_getPath_1), 
        ("getFileName_0", #[], false, m_getFileName_0), 
        ("getWebAppPath_0", #[], false, m_getWebAppPath_0), 
        ("setValue_1", #["String"], false, m_setValue_1), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toValidationInfoDoc_0", #[], false, m_toValidationInfoDoc_0), 
        ("toValidationInfoNode_1", #["Document"], false, m_toValidationInfoNode_1), 
        ("validationInfo_0", #[], false, m_validationInfo_0), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["Node"], false, jinit_1_Node), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryProperties


