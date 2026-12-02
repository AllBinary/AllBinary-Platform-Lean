-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.html
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HtmlPostForm

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_action : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HtmlForm" this #[l_action]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "HtmlPostForm" "setPost_0" #[])
    pure this

initialize JR.registerClass {
    name := "HtmlPostForm",
    javaName := "org.allbinary.logic.visual.dhtml.html.HtmlPostForm",
    super := "HtmlForm",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HtmlPostForm


