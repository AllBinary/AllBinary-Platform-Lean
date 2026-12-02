-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlTags

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (<- JR.call (<- JR.getField this "htmlTagVector") "get_1" #[l_index])


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_htmlTag : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "htmlTagVector") "add_1" #[l_htmlTag])
    pure JV.null


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "htmlTagVector") "size_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "htmlTagVector" (<- JR.new "BasicArrayListD" #[])
    pure this

initialize JR.registerClass {
    name := "HtmlTags",
    javaName := "org.allbinary.logic.visual.dhtml.html.HtmlTags",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("htmlTagVector", JV.null)],
    statics := #[],
    methods := #[
        ("get_1", #["int"], false, m_get_1), 
        ("add_1", #["HtmlTag"], false, m_add_1), 
        ("size_0", #[], false, m_size_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlTags


