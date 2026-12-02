-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.dhtml.style.css.property.font
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FontFamilyView

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CssPropertyView" this #[(<- JR.new "CssProperty" #[(<- JR.getField (<- JR.callStatic "FontFamilyData" "getInstance_0" #[]) "VALUE")])]
    let _ <- jfields this
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_node : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "CssPropertyView" this #[(<- JR.new "CssProperty" #[l_node])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FontFamilyView",
    javaName := "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView",
    super := "CssPropertyView",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["Node"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FontFamilyView


