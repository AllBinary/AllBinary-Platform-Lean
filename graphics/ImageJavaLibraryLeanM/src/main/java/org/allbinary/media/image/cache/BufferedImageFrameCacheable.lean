-- Generated Code Do Not Modify
-- package org.allbinary.media.image.cache
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BufferedImageFrameCacheable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def m_getBufferedImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bufferedImage")


def m_setBufferedImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    JR.setField this "bufferedImage" l_bufferedImage
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def m_setFrame_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_frame : JV := (JR.arg jargs 0)
    JR.setField this "frame" l_frame
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "BufferedImageFrameCacheable" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Frame: ")])
    let _ := (<- JR.call l_stringBuffer "appendlong_1" #[(<- JR.call this "getFrame_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "frame" l_frame
    let _ := (<- JR.call this "setBufferedImage_1" #[l_bufferedImage])
    pure this

initialize JR.registerClass {
    name := "BufferedImageFrameCacheable",
    javaName := "org.allbinary.media.image.cache.BufferedImageFrameCacheable",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("frame", JV.null), ("bufferedImage", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getBufferedImage_0", #[], false, m_getBufferedImage_0), 
        ("setBufferedImage_1", #["BufferedImage"], false, m_setBufferedImage_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("setFrame_1", #["Long"], false, m_setFrame_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_2", #["BufferedImage", "Long"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BufferedImageFrameCacheable


