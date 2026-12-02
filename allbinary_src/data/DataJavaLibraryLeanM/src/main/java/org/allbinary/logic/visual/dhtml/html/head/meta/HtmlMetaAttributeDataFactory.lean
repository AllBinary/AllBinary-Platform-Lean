-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.head.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlMetaAttributeDataFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (<- JR.new "HtmlMetaAttributeData" #[(JV.int 0), (JV.str "HTMLMETA_ATTRIBUTE_NAME")])
    JR.setField this "HTTP_EQUIV" (<- JR.new "HtmlMetaAttributeData" #[(JV.int 1), (JV.str "HTMLMETA_ATTRIBUTE_HTTPEQUIV")])
    JR.setField this "CONTENT" (<- JR.new "HtmlMetaAttributeData" #[(JV.int 2), (JV.str "HTMLMETA_ATTRIBUTE_CONTENT")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlMetaAttributeDataFactory" "instance" (<- JR.new "HtmlMetaAttributeDataFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlMetaAttributeDataFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlMetaAttributeDataFactory",
    javaName := "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("HTTP_EQUIV", JV.null), ("CONTENT", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlMetaAttributeDataFactory


