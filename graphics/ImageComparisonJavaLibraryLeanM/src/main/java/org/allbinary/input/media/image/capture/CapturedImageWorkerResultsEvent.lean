-- Generated Code Do Not Modify
-- package org.allbinary.input.media.image.capture
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CapturedImageWorkerResultsEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getBufferedImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "bufferedImage")


def m_setBufferedImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    JR.setField this "bufferedImage" l_bufferedImage
    pure JV.null


def m_getFrame_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "frame")


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_frame : JV := (JR.arg jargs 1)
    let mut l_bufferedImage : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "AllBinaryEventObject" this #[l_anyType]
    let _ <- jfields this
    JR.setField this "frame" l_frame
    let _ := (<- JR.call this "setBufferedImage_1" #[l_bufferedImage])
    pure this

initialize JR.registerClass {
    name := "CapturedImageWorkerResultsEvent",
    javaName := "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent",
    super := "AllBinaryEventObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("frame", JV.null), ("bufferedImage", JV.null)],
    statics := #[],
    methods := #[
        ("getBufferedImage_0", #[], false, m_getBufferedImage_0), 
        ("setBufferedImage_1", #["BufferedImage"], false, m_setBufferedImage_1), 
        ("getFrame_0", #[], false, m_getFrame_0), 
        ("jinit_3", #["Any", "Long", "BufferedImage"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CapturedImageWorkerResultsEvent


