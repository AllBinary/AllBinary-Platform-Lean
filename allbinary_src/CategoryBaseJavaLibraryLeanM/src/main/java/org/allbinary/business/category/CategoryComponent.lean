-- Generated Code Do Not Modify
-- package org.allbinary.business.category
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CategoryComponent

def jfields (this : JV) : JM JV := do
    JR.setField this "NO_TYPE" (JR.asI (JV.int 0))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTypeId_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "NO_TYPE"))


def m_getTransformDocumentInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_getTransformInfoInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def m_setTransformDocumentInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_viewDocumentInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_toXmlDoc_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_document : JV := (<- JR.callStatic "DomDocumentHelper" "create_0" #[])
    let _ := (<- JR.call l_document "appendChild_1" #[(<- JR.call (<- JR.new "CategoryView" #[(<- JR.callInherited this "CategoryComponent" "getCategoryInterface_0" #[])]) "toXmlNode_1" #[l_document])])
    return l_document


def m_view_0 (this : JV) (jargs : Array JV) : JM JV := do
    return JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_categoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CategoryView" this #[l_categoryInterface]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CategoryComponent",
    javaName := "org.allbinary.business.category.CategoryComponent",
    super := "CategoryView",
    interfaces := #["TransformInterface"],
    isInterface := false,
    fields := #[("NO_TYPE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTypeId_0", #[], false, m_getTypeId_0), 
        ("getTransformDocumentInterface_0", #[], false, m_getTransformDocumentInterface_0), 
        ("getTransformInfoInterface_0", #[], false, m_getTransformInfoInterface_0), 
        ("setTransformDocumentInterface_1", #["TransformDocumentInterface"], false, m_setTransformDocumentInterface_1), 
        ("toXmlDoc_0", #[], false, m_toXmlDoc_0), 
        ("view_0", #[], false, m_view_0), 
        ("jinit_1", #["CategoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CategoryComponent


