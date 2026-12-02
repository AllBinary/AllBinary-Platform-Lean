-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryPrivateTree

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_save_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Saving Category File: ") (<- JR.call l_categoryInterface "getFilePath_0" #[])), this, (JV.str "save()")])
        pure ()
    let mut l_document : JV := (<- JR.call (<- JR.new "CategoryComponent" #[l_categoryInterface]) "toXmlDoc_0" #[])
    let mut l_cryptFileWriter : JV := (<- JR.new "CryptFileWriter" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "UNCRYPTED_EXTENSION"), (<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")])
    let _ := (<- JR.call l_cryptFileWriter "write_2" #[(<- JR.call l_categoryInterface "getFilePath_0" #[]), l_document])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "end"), this, (JV.str "save()")])
        pure ()
    pure JV.null


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_categoryInterface "isLeaf_0" #[]) then
        let mut l_categoryFile : JV := (<- JR.callStatic "AbFile" "createAbFileFromAbPath_1" #[(<- JR.call l_categoryInterface "getFilePath_0" #[])])
        if JR.truth (<- JR.call l_categoryFile "delete_0" #[]) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Removed: ") (<- JR.call l_categoryInterface "getFilePath_0" #[])), this, (JV.str "delete(CategoryInterface)")])
                pure ()
            pure ()
        pure ()
    else
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLLOGGING")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Not a leaf unable to remove"), this, (JV.str "delete(CategoryInterface)")])
            pure ()
        pure ()
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "CATEGORY")]) then
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField l_commonStrings "START"), this, (JV.str "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")])
        pure ()
    JR.setField this "categoryFactoryInterface" l_categoryFactoryInterface
    pure this

initialize JR.registerClass {
    name := "CategoryPrivateTree",
    javaName := "org.allbinary.data.tree.category.CategoryPrivateTree",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("categoryFactoryInterface", JV.null)],
    statics := #[],
    methods := #[
        ("save_1", #["CategoryInterface"], false, m_save_1), 
        ("delete_1", #["CategoryInterface"], false, m_delete_1), 
        ("jinit_1", #["CategoryFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryPrivateTree


