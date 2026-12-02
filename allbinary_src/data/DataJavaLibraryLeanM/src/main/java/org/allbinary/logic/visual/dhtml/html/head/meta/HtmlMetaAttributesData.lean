-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.head.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlMetaAttributesData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME_VALUE" (JV.str "name")
    JR.setField this "HTTP_EQUIV_VALUE" (JV.str "http-equiv")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlMetaAttributesData" "instance" (<- JR.new "HtmlMetaAttributesData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlMetaAttributesData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlMetaAttributesData",
    javaName := "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributesData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME_VALUE", JV.null), ("HTTP_EQUIV_VALUE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlMetaAttributesData


