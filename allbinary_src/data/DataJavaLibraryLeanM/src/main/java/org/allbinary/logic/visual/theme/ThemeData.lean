-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.theme
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ThemeData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "THEME_NAME")
    JR.setField this "PATH" (JV.str "THEME_PATH")
    JR.setField this "PREVIEW_IMAGE_NAME" (JV.str "THEME_PREVIEW_IMAGE_NAME")
    JR.setField this "PREVIEW_IMAGE_PATH" (JV.str "THEME_PREVIEW_IMAGE_PATH")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ThemeData" "instance" (<- JR.new "ThemeData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ThemeData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ThemeData",
    javaName := "org.allbinary.logic.visual.theme.ThemeData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("PATH", JV.null), ("PREVIEW_IMAGE_NAME", JV.null), ("PREVIEW_IMAGE_PATH", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ThemeData


