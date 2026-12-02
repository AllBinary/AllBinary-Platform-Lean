-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryModifierTree

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_CategoryModifierTree" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_newChildCategoryInterface : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryModifierTree") "putF_3" #[(JV.str "Inserting"), this, (JV.str "insert()")])
            pure ()
        if JR.truth (<- JR.call (<- JR.call l_parentCategoryInterface "isValid_0" #[]) "booleanValue_0" #[]) then
            let _ := (<- JR.call l_parentCategoryInterface "addChild_1" #[l_newChildCategoryInterface])
            let mut l_directoryToBeCreatedAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call (<- JR.call l_newChildCategoryInterface "getRootFilePath_0" #[]) "toString_0" #[]) (<- JR.call (<- JR.call l_newChildCategoryInterface "getPath_0" #[]) "toString_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            let _ := (<- JR.call (<- JR.getField this "directory") "create_1" #[l_directoryToBeCreatedAbPath])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryModifierTree") "putF_3" #[(JV.str "Saving"), this, (JV.str "insert()")])
                pure ()
            let _ := (<- JR.callInherited this "CategoryModifierTree" "save_1" #[l_parentCategoryInterface])
            let _ := (<- JR.callInherited this "CategoryModifierTree" "save_1" #[l_newChildCategoryInterface])
            pure ()
        else
            throw (<- JR.new "Exception" #[(JV.str "Will Not Add Null Category")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryModifierTree") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "FAILURE"), this, (JV.str "insert"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    pure JV.null


def m_delete_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_parentCategoryInterface : JV := (JR.arg jargs 0)
    let mut l_existingChildCategoryInterface : JV := (JR.arg jargs 1)
    try
        if JR.truth (<- JR.call (<- JR.call l_parentCategoryInterface "isValid_0" #[]) "booleanValue_0" #[]) then
            let _ := (<- JR.call l_parentCategoryInterface "addChild_1" #[l_existingChildCategoryInterface])
            let mut l_directoryToBeDeletedAbPath : JV := (<- JR.new "AbPath" #[(<- JR.concat (<- JR.call (<- JR.call l_existingChildCategoryInterface "getRootFilePath_0" #[]) "toString_0" #[]) (<- JR.call (<- JR.call l_existingChildCategoryInterface "getPath_0" #[]) "toString_0" #[])), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
            let _ := (<- JR.callInherited this "CategoryModifierTree" "delete_1" #[l_existingChildCategoryInterface])
            let _ := (<- JR.call l_parentCategoryInterface "removeChild_1" #[l_existingChildCategoryInterface])
            let _ := (<- JR.callInherited this "CategoryModifierTree" "save_1" #[l_parentCategoryInterface])
            let _ := (<- JR.call (<- JR.getField this "directory") "remove_1" #[l_directoryToBeDeletedAbPath])
            pure ()
        else
            throw (<- JR.new "Exception" #[(JV.str "Will Not Add Null Category")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryModifierTree") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "FAILURE"), this, (<- JR.getField (<- JR.getField this "commonStrings") "delete"), l_e])
                pure ()
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CategoryPrivateTree" this #[l_categoryFactoryInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_CategoryModifierTree") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "CategoryModifierTree",
    javaName := "org.allbinary.data.tree.category.CategoryModifierTree",
    super := "CategoryPrivateTree",
    interfaces := #["CategoryModifierTreeInterface"],
    isInterface := false,
    fields := #[("logUtil_CategoryModifierTree", JV.null), ("commonStrings", JV.null), ("directory", JV.null)],
    statics := #[],
    methods := #[
        ("insert_2", #["CategoryInterface", "CategoryInterface"], false, m_insert_2), 
        ("delete_2", #["CategoryInterface", "CategoryInterface"], false, m_delete_2), 
        ("jinit_1", #["CategoryFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryModifierTree


