-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogoData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "LOGO_NAME")
    JR.setField this "IMAGEPATH" (JV.str "LOGO_IMAGE_PATH")
    JR.setField this "IMAGEFILENAME" (JV.str "LOGO_IMAGE_FILE_NAME")
    JR.setField this "IMAGE" (JV.str "LOGO_IMAGE")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogoData" "instance" (<- JR.new "LogoData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LogoData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "LogoData",
    javaName := "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("IMAGEPATH", JV.null), ("IMAGEFILENAME", JV.null), ("IMAGE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogoData


