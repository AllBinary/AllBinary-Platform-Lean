-- Generated Code Do Not Modify
-- package org.allbinary.graphics.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorCacheable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "key")


def m_getColor_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "color")


def m_setColor_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_color : JV := (JR.arg jargs 0)
    JR.setField this "color" l_color
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "key" l_key
    JR.setField this "color" (<- JR.new "Color" #[(<- JR.call (l_key) "intValue_0" #[])])
    pure this

initialize JR.registerClass {
    name := "ColorCacheable",
    javaName := "org.allbinary.graphics.color.ColorCacheable",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("key", JV.null), ("color", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getColor_0", #[], false, m_getColor_0), 
        ("setColor_1", #["Color"], false, m_setColor_1), 
        ("jinit_1", #["Any"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorCacheable


