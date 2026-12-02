-- Generated Code Do Not Modify
-- package org.allbinary.business.category.properties
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryPropertiesView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toXmlNode_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (JR.arg jargs 0)
    let mut l_categoryNode : JV := (<- JR.call l_document "createElement_1" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "NAME")])
    let mut l_newCategoryNode : JV := l_categoryNode
    let _ := (<- JR.call l_newCategoryNode "setAttribute_2" #[(<- JR.getField (<- JR.callStatic "CategoryData" "getInstance_0" #[]) "LABEL"), (<- JR.call (<- JR.getField this "categoryPropertiesInterface") "getValue_0" #[])])
    return l_categoryNode


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryPropertiesInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "categoryPropertiesInterface" l_categoryPropertiesInterface
    pure this

initialize JR.registerClass {
    name := "CategoryPropertiesView",
    javaName := "org.allbinary.business.category.properties.CategoryPropertiesView",
    super := "Object",
    interfaces := #["DomNodeInterface"],
    isInterface := false,
    fields := #[("categoryPropertiesInterface", JV.null)],
    statics := #[],
    methods := #[
        ("toXmlNode_1", #["Document"], false, m_toXmlNode_1), 
        ("jinit_1", #["CategoryPropertiesInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryPropertiesView


