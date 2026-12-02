-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OpenGLESStrings

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_set_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_initFont_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_update_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_width : JV := (JR.asI (JR.arg jargs 1))
    let mut l_height : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_drawChar_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_character : JV := (JR.asC (JR.arg jargs 2))
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_anchor : JV := (JR.asI (JR.arg jargs 5))
    throw (<- JR.new "RuntimeException" #[])


def m_drawChars_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_data : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let mut l_length : JV := (JR.asI (JR.arg jargs 4))
    let mut l_x : JV := (JR.asI (JR.arg jargs 5))
    let mut l_y : JV := (JR.asI (JR.arg jargs 6))
    let mut l_anchor : JV := (JR.asI (JR.arg jargs 7))
    throw (<- JR.new "RuntimeException" #[])


def m_drawString_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_string : JV := (JR.arg jargs 2)
    let mut l_x : JV := (JR.asI (JR.arg jargs 3))
    let mut l_y : JV := (JR.asI (JR.arg jargs 4))
    let mut l_anchor : JV := (JR.asI (JR.arg jargs 5))
    throw (<- JR.new "RuntimeException" #[])


def m_drawSubstring_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gl : JV := (JR.arg jargs 0)
    let mut l_graphics : JV := (JR.arg jargs 1)
    let mut l_string : JV := (JR.arg jargs 2)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 3))
    let mut l_len : JV := (JR.asI (JR.arg jargs 4))
    let mut l_x : JV := (JR.asI (JR.arg jargs 5))
    let mut l_y : JV := (JR.asI (JR.arg jargs 6))
    let mut l_anchor : JV := (JR.asI (JR.arg jargs 7))
    throw (<- JR.new "RuntimeException" #[])


def m_charWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ch : JV := (JR.asC (JR.arg jargs 0))
    throw (<- JR.new "RuntimeException" #[])


def m_charsWidth_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ch : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_length : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_stringWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_stringWidth_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_len : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OpenGLESStrings",
    javaName := "org.allbinary.graphics.opengles.OpenGLESStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("set_1", #["GL10"], false, m_set_1), 
        ("initFont_3", #["GL10", "int", "int"], false, m_initFont_3), 
        ("update_3", #["GL10", "int", "int"], false, m_update_3), 
        ("drawChar_6", #["GL10", "Graphics", "char", "int", "int", "int"], false, m_drawChar_6), 
        ("drawChars_8", #["GL10", "Graphics", "charArr", "int", "int", "int", "int", "int"], false, m_drawChars_8), 
        ("drawString_6", #["GL10", "Graphics", "String", "int", "int", "int"], false, m_drawString_6), 
        ("drawSubstring_8", #["GL10", "Graphics", "String", "int", "int", "int", "int", "int"], false, m_drawSubstring_8), 
        ("charWidth_1", #["char"], false, m_charWidth_1), 
        ("charsWidth_3", #["charArr", "int", "int"], false, m_charsWidth_3), 
        ("stringWidth_1", #["String"], false, m_stringWidth_1), 
        ("stringWidth_3", #["String", "int", "int"], false, m_stringWidth_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OpenGLESStrings


