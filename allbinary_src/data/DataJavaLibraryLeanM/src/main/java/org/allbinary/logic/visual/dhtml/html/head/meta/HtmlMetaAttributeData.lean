-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.head.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlMetaAttributeData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_equals_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlMetaAttributeData : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.getField l_htmlMetaAttributeData "id") (<- JR.getField this "id")) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "name")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_id : JV := (JR.asI (JR.arg jargs 0))
    let mut l_value : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" l_value
    JR.setField this "id" (JR.asI l_id)
    pure this

initialize JR.registerClass {
    name := "HtmlMetaAttributeData",
    javaName := "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("id", (JV.int 0)), ("name", JV.null)],
    statics := #[],
    methods := #[
        ("equals_1", #["HtmlMetaAttributeData"], false, m_equals_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["int", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlMetaAttributeData


