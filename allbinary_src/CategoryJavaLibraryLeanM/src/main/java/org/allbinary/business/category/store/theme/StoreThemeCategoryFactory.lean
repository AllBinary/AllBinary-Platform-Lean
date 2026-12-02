-- Generated Code Do Not Modify
-- package org.allbinary.business.category.store.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreThemeCategoryFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRootInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "RootStoreThemeCategoryPropertiesFactory" #[(<- JR.getField this "transformInfoInterface")])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_categoryPropertiesFactoryInterface, (JV.int 0)])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getRootInstance()"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getRootInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryAbPath : JV := (JR.arg jargs 0)
    try
        let mut l_level : JV := (JR.asI (<- JR.callStatic "CategoryUtil" "getPathLevel_1" #[l_categoryAbPath]))
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "RootStoreThemeCategoryPropertiesFactory" #[(<- JR.getField this "transformInfoInterface"), l_categoryAbPath])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_categoryPropertiesFactoryInterface, l_level])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getRootInstance(String)"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getRootInstanceFromNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "RootStoreThemeCategoryPropertiesFactory" #[(<- JR.getField this "transformInfoInterface"), l_node])
        let mut l_categoryPath : JV := (<- JR.new "AbPath" #[(<- JR.callStatic "CategoryUtil" "getNameFromNode_1" #[l_node]), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_level : JV := (JR.asI (<- JR.callStatic "CategoryUtil" "getPathLevel_1" #[l_categoryPath]))
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_node, l_categoryPropertiesFactoryInterface, l_level])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getRootInstance(node)"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_getInstance_2_String_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPath : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryPath])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_categoryPropertiesFactoryInterface, l_level])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_getInstance_3_CategoryInterface_CategoryInterface_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_categoryPath : JV := (JR.arg jargs 2)
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryPath])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface , String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex4
    pure JV.null


def m_getInstance_2_Node_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_node])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_categoryPropertiesFactoryInterface, l_level])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(Node, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex5
    pure JV.null


def m_getInstance_3_CategoryInterface_CategoryInterface_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_node : JV := (JR.arg jargs 2)
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_node])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, Node, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex6
    pure JV.null


def m_getInstance_2_HashMap_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 0)
    let mut l_level : JV := (JR.asI (JR.arg jargs 1))
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryPropertiesHashMap])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_categoryPropertiesFactoryInterface, l_level])
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(HashMap)"), l_e])
                pure ()
            return JV.null
        else
            throw jex7
    pure JV.null


def m_getInstance_3_CategoryInterface_CategoryInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 2)
    try
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryPropertiesHashMap])
        return (<- JR.new "StoreThemeCategory" #[(<- JR.getField this "transformInfoInterface"), l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, HashMap)"), l_e])
                pure ()
            return JV.null
        else
            throw jex8
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_transformInfoInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")])
        pure ()
    JR.setField this "transformInfoInterface" l_transformInfoInterface
    pure this

initialize JR.registerClass {
    name := "StoreThemeCategoryFactory",
    javaName := "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory",
    super := "Object",
    interfaces := #["CategoryFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("transformInfoInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getRootInstance_0", #[], false, m_getRootInstance_0), 
        ("getRootInstance_1", #["AbPath"], false, m_getRootInstance_1), 
        ("getRootInstanceFromNode_1", #["Node"], false, m_getRootInstanceFromNode_1), 
        ("getInstance_2", #["String", "int"], false, m_getInstance_2_String_int), 
        ("getInstance_3", #["CategoryInterface", "CategoryInterface", "String"], false, m_getInstance_3_CategoryInterface_CategoryInterface_String), 
        ("getInstance_2", #["Node", "int"], false, m_getInstance_2_Node_int), 
        ("getInstance_3", #["CategoryInterface", "CategoryInterface", "Node"], false, m_getInstance_3_CategoryInterface_CategoryInterface_Node), 
        ("getInstance_2", #["HashMap", "int"], false, m_getInstance_2_HashMap_int), 
        ("getInstance_3", #["CategoryInterface", "CategoryInterface", "HashMap"], false, m_getInstance_3_CategoryInterface_CategoryInterface_HashMap), 
        ("jinit_1", #["TransformInfoInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreThemeCategoryFactory


