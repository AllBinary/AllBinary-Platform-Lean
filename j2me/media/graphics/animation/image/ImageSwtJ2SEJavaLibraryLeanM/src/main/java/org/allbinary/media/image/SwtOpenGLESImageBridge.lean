-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SwtOpenGLESImageBridge

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addImage_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    return (<- JR.call l_util "addImage_1" #[l_image])


def m_isCustomScaling_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (JR.arg jargs 0)
    let mut l_image : JV := (JR.arg jargs 1)
    return (<- JR.call l_util "isCustomScaling_1" #[l_image])


def m_getOpenGLESImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    return l_image


def m_getBitmapImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField l_image "openGLBitmap") "getImage_0" #[])


def m_asImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    return l_image


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SwtOpenGLESImageBridge",
    javaName := "org.allbinary.media.image.SwtOpenGLESImageBridge",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("addImage_2", #["OpenGLUtil", "J_javax_microedition_lcdui_Image"], true, m_addImage_2), 
        ("isCustomScaling_2", #["OpenGLESImageExclusionUtil", "J_javax_microedition_lcdui_Image"], true, m_isCustomScaling_2), 
        ("getOpenGLESImage_1", #["J_javax_microedition_lcdui_Image"], true, m_getOpenGLESImage_1), 
        ("getBitmapImage_1", #["OpenGLESImage"], true, m_getBitmapImage_1), 
        ("asImage_1", #["OpenGLESImage"], true, m_asImage_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SwtOpenGLESImageBridge


