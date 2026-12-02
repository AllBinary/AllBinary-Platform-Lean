-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageIOUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_read_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "ImageIO" "read_1" #[(<- JR.callStatic "AbFileNativeUtil" "get_1" #[l_file])])


def m_write_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_renderedImage : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_file : JV := (JR.arg jargs 2)
    return (<- JR.callStatic "ImageIO" "write_3" #[l_renderedImage, l_name, (<- JR.callStatic "AbFileNativeUtil" "get_1" #[l_file])])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ImageIOUtil",
    javaName := "org.allbinary.logic.visual.media.ImageIOUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("read_1", #["AbFile"], true, m_read_1), 
        ("write_3", #["RenderedImage", "String", "AbFile"], true, m_write_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageIOUtil


