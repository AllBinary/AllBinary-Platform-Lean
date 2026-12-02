-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.title
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TitleData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "TITLE_NAME")
    JR.setField this "TEXT" (JV.str "TITLE_TEXT")
    JR.setField this "VIEWNAMEKEY" (JV.str "Title")
    JR.setField this "MAXLEN" (JR.asI (JV.int 255))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TitleData" "instance" (<- JR.new "TitleData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TitleData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TitleData",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("TEXT", JV.null), ("VIEWNAMEKEY", JV.null), ("MAXLEN", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TitleData


