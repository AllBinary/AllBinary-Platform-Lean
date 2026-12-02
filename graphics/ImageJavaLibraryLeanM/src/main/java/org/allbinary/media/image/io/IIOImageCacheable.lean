-- Generated Code Do Not Modify
-- package org.allbinary.media.image.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_IIOImageCacheable

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "key")


def m_setBufferedImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "setIioImage_1" #[(<- JR.new "IIOImage" #[l_bufferedImage, JV.null, JV.null])])
    pure JV.null


def m_getIioImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "iioImage")


def m_setIioImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_iioImage : JV := (JR.arg jargs 0)
    JR.setField this "iioImage" l_iioImage
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.callInherited this "IIOImageCacheable" "getClass_0" #[]) "getName_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Reusable IIOImage")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "key" l_key
    pure this

initialize JR.registerClass {
    name := "IIOImageCacheable",
    javaName := "org.allbinary.media.image.io.IIOImageCacheable",
    super := "Object",
    interfaces := #["CacheableInterface"],
    isInterface := false,
    fields := #[("key", JV.null), ("iioImage", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("setBufferedImage_1", #["BufferedImage"], false, m_setBufferedImage_1), 
        ("getIioImage_0", #[], false, m_getIioImage_0), 
        ("setIioImage_1", #["IIOImage"], false, m_setIioImage_1), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_IIOImageCacheable


