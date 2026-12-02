-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageUnifierCell

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "width")


def m_setWidth_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.arg jargs 0)
    JR.setField this "width" l_width
    pure JV.null


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "height")


def m_setHeight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_height : JV := (JR.arg jargs 0)
    JR.setField this "height" l_height
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_width : JV := (JR.arg jargs 0)
    let mut l_height : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setWidth_1" #[l_width])
    let _ := (<- JR.call this "setHeight_1" #[l_height])
    pure this

initialize JR.registerClass {
    name := "ImageUnifierCell",
    javaName := "org.allbinary.media.image.ImageUnifierCell",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("width", JV.null), ("height", JV.null)],
    statics := #[],
    methods := #[
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("setWidth_1", #["Integer"], false, m_setWidth_1), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("setHeight_1", #["Integer"], false, m_setHeight_1), 
        ("jinit_2", #["Integer", "Integer"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageUnifierCell


