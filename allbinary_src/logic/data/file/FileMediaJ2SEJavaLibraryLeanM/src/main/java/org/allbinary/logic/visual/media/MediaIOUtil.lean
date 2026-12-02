-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.media
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MediaIOUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "MediaIOUtil" "instance" (<- JR.new "MediaIOUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "MediaIOUtil" "instance")


def m_getReaderFormatNames_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "ImageIO" "getReaderFormatNames_0" #[])


def m_getWriterFormatNames_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "ImageIO" "getWriterFormatNames_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MediaIOUtil",
    javaName := "org.allbinary.logic.visual.media.MediaIOUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getReaderFormatNames_0", #[], false, m_getReaderFormatNames_0), 
        ("getWriterFormatNames_0", #[], false, m_getWriterFormatNames_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MediaIOUtil


