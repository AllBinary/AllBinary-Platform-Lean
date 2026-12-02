-- Generated Code Do Not Modify
-- package org.allbinary.business.category.hierarchy
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryHierarchy

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getLevel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "level"))


def m_getLevelString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "Integer" "toString_1" #[(<- JR.getField this "level")])


def m_setLevel_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "level" (JR.asI l_level)
    pure JV.null


def m_setParent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    JR.setField this "parentCategoryInterface" l_categoryInterface
    pure JV.null


def m_setRoot_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    JR.setField this "rootCategoryInterface" l_categoryInterface
    pure JV.null


def m_getRoot_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rootCategoryInterface")


def m_getParent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "parentCategoryInterface")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "level" (JR.asI (JV.int 0))
    let _ := (<- JR.call this "setRoot_1" #[l_rootCategoryInterface])
    let _ := (<- JR.call this "setParent_1" #[l_parentCategoryInterface])
    pure this


def jinit_3_CategoryInterface_CategoryInterface_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_level : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "level" (JR.asI l_level)
    let _ := (<- JR.call this "setRoot_1" #[l_rootCategoryInterface])
    let _ := (<- JR.call this "setParent_1" #[l_parentCategoryInterface])
    pure this


def jinit_3_CategoryInterface_CategoryInterface_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 1)
    let mut l_categoryPropertiesHashMap : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_levelString : JV := (<- JR.call (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "getNonNull_1" #[(<- JR.call l_categoryPropertiesHashMap "get_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "LEVEL")])])
    JR.setField this "level" (JR.asI (<- JR.call (<- JR.callStatic "Integer" "valueOf_1" #[l_levelString]) "intValue_0" #[]))
    let _ := (<- JR.call this "setRoot_1" #[l_rootCategoryInterface])
    let _ := (<- JR.call this "setParent_1" #[l_parentCategoryInterface])
    pure this

initialize JR.registerClass {
    name := "CategoryHierarchy",
    javaName := "org.allbinary.business.category.hierarchy.CategoryHierarchy",
    super := "Object",
    interfaces := #["CategoryHierarchyInterface"],
    isInterface := false,
    fields := #[("rootCategoryInterface", JV.null), ("parentCategoryInterface", JV.null), ("level", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getLevel_0", #[], false, m_getLevel_0), 
        ("getLevelString_0", #[], false, m_getLevelString_0), 
        ("setLevel_1", #["int"], false, m_setLevel_1), 
        ("setParent_1", #["CategoryInterface"], false, m_setParent_1), 
        ("setRoot_1", #["CategoryInterface"], false, m_setRoot_1), 
        ("getRoot_0", #[], false, m_getRoot_0), 
        ("getParent_0", #[], false, m_getParent_0), 
        ("jinit_2", #["CategoryInterface", "CategoryInterface"], false, jinit_2), 
        ("jinit_3", #["CategoryInterface", "CategoryInterface", "int"], false, jinit_3_CategoryInterface_CategoryInterface_int), 
        ("jinit_3", #["CategoryInterface", "CategoryInterface", "HashMap"], false, jinit_3_CategoryInterface_CategoryInterface_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryHierarchy


