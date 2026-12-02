-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreThemeCategory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "transformInfoInterface")


def m_addThemes_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_themesNode : JV := (<- JR.callStatic "DomSearchHelper" "getNode_2" #[(<- JR.getField (<- JR.callStatic "ThemesData" "getInstance_0" #[]) "NAME"), (<- JR.call l_node "getChildNodes_0" #[])])
    let mut l_nodeList : JV := (<- JR.call l_themesNode "getChildNodes_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_nodeList "getLength_0" #[]))) then break
            let mut l_themeNode : JV := (<- JR.call l_nodeList "item_1" #[l_index])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.call l_themeNode "getNodeName_0" #[]) "compareTo_1" #[(<- JR.getField (<- JR.callStatic "ThemeData" "getInstance_0" #[]) "NAME")]) (JV.int 0)) then
                let _ := (<- JR.call (<- JR.getField this "themeVector") "add_1" #[(<- JR.new "ThemeValidation" #[this, l_themeNode])])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_addTheme_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_themeValidation : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "themeVector") "add_1" #[l_themeValidation])
    pure JV.null


def m_getThemes_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "themeVector")


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JR.not (<- JR.call (<- JR.callSuper "Category" this "isValid_0" #[]) "booleanValue_0" #[])) then
        return (JV.bool false)
    return (JV.bool true)


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryHashMap : JV := (<- JR.callSuper "Category" this "toHashMap_0" #[])
    let _ := (<- JR.call l_categoryHashMap "put_2" #[(<- JR.getField (<- JR.callStatic "ThemesData" "getInstance_0" #[]) "NAME"), (<- JR.getField this "themeVector")])
    return l_categoryHashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryVector : JV := (<- JR.callSuper "Category" this "toVector_0" #[])
    return l_categoryVector


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 1)
    let mut l_level : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Category" this #[l_categoryPropertiesFactoryInterface, l_level]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "themeVector" (<- JR.new "BasicArrayListD" #[])
    pure this


def jinit_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 2)
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Category" this #[l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "themeVector" (<- JR.new "BasicArrayListD" #[])
    pure this


def jinit_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 2)
    let mut l_level : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "Category" this #[l_categoryPropertiesFactoryInterface, l_level]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "themeVector" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "addThemes_1" #[l_node])
    pure this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let mut l_node : JV := (JR.arg jargs 1)
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 2)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 3)
    let mut l_categoryPropertiesFactoryInterface : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Category" this #[l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]
    let _ <- jfields this
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    JR.setField this "themeVector" (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call this "addThemes_1" #[l_node])
    pure this

initialize JR.registerClass {
    name := "StoreThemeCategory",
    javaName := "org.allbinary.business.category.store.theme.StoreThemeCategory",
    super := "Category",
    interfaces := #["StoreThemeCategoryInterface"],
    isInterface := false,
    fields := #[("transformInfoInterface", JV.null), ("themeVector", JV.null)],
    statics := #[],
    methods := #[
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("addThemes_1", #["Node"], false, m_addThemes_1), 
        ("addTheme_1", #["ThemeValidation"], false, m_addTheme_1), 
        ("getThemes_0", #[], false, m_getThemes_0), 
        ("isValid_0", #[], false, m_isValid_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("jinit_3", #["TransformInfoInterface", "CategoryPropertiesFactoryInterface", "int"], false, jinit_3), 
        ("jinit_4", #["TransformInfoInterface", "CategoryInterface", "CategoryInterface", "CategoryPropertiesFactoryInterface"], false, jinit_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface), 
        ("jinit_4", #["TransformInfoInterface", "Node", "CategoryPropertiesFactoryInterface", "int"], false, jinit_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int), 
        ("jinit_5", #["TransformInfoInterface", "Node", "CategoryInterface", "CategoryInterface", "CategoryPropertiesFactoryInterface"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreThemeCategory


