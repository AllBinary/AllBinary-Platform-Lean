-- Generated Code Do Not Modify
-- package org.allbinary.business.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryAbstractFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRootInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getRootInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryAbPath : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getRootInstanceFromNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getInstance_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryName : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getInstance(String)")])
            pure ()
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryName])
        return (<- JR.new "Category" #[l_categoryPropertiesFactoryInterface])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getInstance_3_CategoryInterface_CategoryInterface_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_categoryName : JV := (JR.arg jargs 2)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, String)")])
            pure ()
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryName])
        return (<- JR.new "Category" #[l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface , String, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getInstance_1_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getInstance(Node)")])
            pure ()
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_node])
        return (<- JR.new "Category" #[l_categoryPropertiesFactoryInterface])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(Node, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_getInstance_3_CategoryInterface_CategoryInterface_Node (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_node : JV := (JR.arg jargs 2)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, Node)")])
            pure ()
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_node])
        return (<- JR.new "Category" #[l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "ENTITYFACTORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, Node, int)"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_getInstance_3_CategoryInterface_CategoryInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 2)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, HashMap)")])
            pure ()
        let mut l_categoryPropertiesFactoryInterface : JV := (<- JR.new "CategoryPropertiesFactory" #[l_categoryPropertiesHashMap])
        return (<- JR.new "Category" #[l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORYERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstance(CategoryInterface, CategoryInterface, HashMap)"), l_e])
                pure ()
            return JV.null
        else
            throw jex4
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CategoryAbstractFactory",
    javaName := "org.allbinary.business.category.CategoryAbstractFactory",
    super := "Object",
    interfaces := #["CategoryFactoryInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("getRootInstance_0", #[], false, m_getRootInstance_0), 
        ("getRootInstance_1", #["AbPath"], false, m_getRootInstance_1), 
        ("getRootInstanceFromNode_1", #["Node"], false, m_getRootInstanceFromNode_1), 
        ("getInstance_1", #["String"], false, m_getInstance_1_String), 
        ("getInstance_3", #["CategoryInterface", "CategoryInterface", "String"], false, m_getInstance_3_CategoryInterface_CategoryInterface_String), 
        ("getInstance_1", #["Node"], false, m_getInstance_1_Node), 
        ("getInstance_3", #["CategoryInterface", "CategoryInterface", "Node"], false, m_getInstance_3_CategoryInterface_CategoryInterface_Node), 
        ("getInstance_3", #["CategoryInterface", "CategoryInterface", "HashMap"], false, m_getInstance_3_CategoryInterface_CategoryInterface_HashMap), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryAbstractFactory


