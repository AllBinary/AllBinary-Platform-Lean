-- Generated Code Do Not Modify
-- package org.allbinary.business.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryData

def jfields (this : JV) : JM JV := do
    JR.setField this "PARENT" (JV.str "CATEGORY_PARENT")
    JR.setField this "NAME" (JV.str "CATEGORY_NAME")
    JR.setField this "PATH" (JV.str "CATEGORY_PATH")
    JR.setField this "LABEL" (JV.str "CATEGORY_LABEL")
    JR.setField this "VIEW" (JV.str "CATEGORY_VIEW_CATEGORY")
    JR.setField this "LEVEL" (JV.str "CATEGORY_LEVEL")
    JR.setField this "REQUEST" (JV.str "request")
    JR.setField this "ROOTCATEGORY" (JV.str "Category")
    JR.setField this "UNCRYPTED_EXTENSION" (<- JR.getField (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[]) "UNCRYPTED_EXTENSION")
    JR.setField this "ENCRYPTED_EXTENSION" (<- JR.getField (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[]) "ENCRYPTED_EXTENSION")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "CategoryData" "instance" (<- JR.new "CategoryData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "CategoryData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CategoryData",
    javaName := "org.allbinary.business.category.CategoryData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PARENT", JV.null), ("NAME", JV.null), ("PATH", JV.null), ("LABEL", JV.null), ("VIEW", JV.null), ("LEVEL", JV.null), ("REQUEST", JV.null), ("ROOTCATEGORY", JV.null), ("UNCRYPTED_EXTENSION", JV.null), ("ENCRYPTED_EXTENSION", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryData


