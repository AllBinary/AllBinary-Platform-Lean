-- Generated Code Do Not Modify
-- package org.allbinary.media.image.cache
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BufferedImageCacheable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "key")


def m_getBufferedImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bufferedImage")


def m_setBufferedImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    JR.setField this "bufferedImage" l_bufferedImage
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "BufferedImageCacheable" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " ")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.call this "getKey_0" #[]) "toString_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "key" l_key
    let _ := (<- JR.call this "setBufferedImage_1" #[(<- JR.new "BufferedImage" #[(<- JR.call l_key "getWidth_0" #[]), (<- JR.call l_key "getHeight_0" #[]), (<- JR.call l_key "getType_0" #[])])])
    pure this

initialize JR.registerClass {
    name := "BufferedImageCacheable",
    javaName := "org.allbinary.media.image.cache.BufferedImageCacheable",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("key", JV.null), ("bufferedImage", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("getBufferedImage_0", #[], false, m_getBufferedImage_0), 
        ("setBufferedImage_1", #["BufferedImage"], false, m_setBufferedImage_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["BufferedImageInfo"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BufferedImageCacheable


