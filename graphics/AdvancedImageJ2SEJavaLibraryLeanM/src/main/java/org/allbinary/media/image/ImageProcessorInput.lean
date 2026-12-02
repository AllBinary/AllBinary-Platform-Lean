-- Generated Code Do Not Modify
-- package org.allbinary.media.image
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ImageProcessorInput

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getBufferedImageArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bufferedImageArray")


def m_getFiles_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "files")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_files : JV := (JR.arg jargs 0)
    let mut l_bufferedImageArray : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "bufferedImageArray" l_bufferedImageArray
    JR.setField this "files" l_files
    pure this

initialize JR.registerClass {
    name := "ImageProcessorInput",
    javaName := "org.allbinary.media.image.ImageProcessorInput",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("bufferedImageArray", JV.null), ("files", JV.null)],
    statics := #[],
    methods := #[
        ("getBufferedImageArray_0", #[], false, m_getBufferedImageArray_0), 
        ("getFiles_0", #[], false, m_getFiles_0), 
        ("jinit_2", #["FileArr", "BufferedImageArr"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ImageProcessorInput


