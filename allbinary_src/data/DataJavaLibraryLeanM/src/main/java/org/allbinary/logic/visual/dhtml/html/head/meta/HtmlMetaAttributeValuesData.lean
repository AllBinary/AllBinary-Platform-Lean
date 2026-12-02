-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.head.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlMetaAttributeValuesData

def jfields (this : JV) : JM JV := do
    JR.setField this "ABSTRACT" (JV.str "abstract")
    JR.setField this "DESCRIPTION" (JV.str "description")
    JR.setField this "KEYWORDS" (JV.str "keywords")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlMetaAttributeValuesData" "instance" (<- JR.new "HtmlMetaAttributeValuesData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlMetaAttributeValuesData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlMetaAttributeValuesData",
    javaName := "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ABSTRACT", JV.null), ("DESCRIPTION", JV.null), ("KEYWORDS", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlMetaAttributeValuesData


