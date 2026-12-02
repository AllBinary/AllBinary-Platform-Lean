-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html.head.meta
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlMetaData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "HTMLMETA_NAME")
    JR.setField this "LABEL" (JV.str "HTMLMETA_LABEL")
    JR.setField this "VALUE" (JV.str "meta")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "HtmlMetaData" "instance" (<- JR.new "HtmlMetaData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "HtmlMetaData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "HtmlMetaData",
    javaName := "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("LABEL", JV.null), ("VALUE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlMetaData


