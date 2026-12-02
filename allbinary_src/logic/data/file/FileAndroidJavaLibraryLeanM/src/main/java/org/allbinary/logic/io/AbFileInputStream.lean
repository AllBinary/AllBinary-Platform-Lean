-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbFileInputStream

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_mark_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_readlimit : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "fileInputStream") "mark_1" #[l_readlimit])
    pure JV.null


def m_markSupported_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "fileInputStream") "markSupported_0" #[])


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "fileInputStream") "reset_0" #[])
    pure JV.null


def m_available_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "fileInputStream") "available_0" #[]))


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "fileInputStream") "close_0" #[])
    pure JV.null


def m_getChannel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "fileInputStream") "getChannel_0" #[])


def m_read_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "fileInputStream") "read_0" #[]))


def m_read_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_b : JV := (JR.arg jargs 0)
    return (JR.asI (<- JR.call (<- JR.getField this "fileInputStream") "read_1" #[l_b]))


def m_read_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buffer : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_count : JV := (JR.asI (JR.arg jargs 2))
    return (JR.asI (<- JR.call (<- JR.getField this "fileInputStream") "read_3" #[l_buffer, l_offset, l_count]))


def m_skip_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_n : JV := (JR.asJ (JR.arg jargs 0))
    return (JR.asJ (<- JR.call (<- JR.getField this "fileInputStream") "skip_1" #[l_n]))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileInputStream : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "InputStream" this #[]
    let _ <- jfields this
    JR.setField this "fileInputStream" l_fileInputStream
    pure this

initialize JR.registerClass {
    name := "AbFileInputStream",
    javaName := "org.allbinary.logic.io.AbFileInputStream",
    super := "InputStream",
    interfaces := #[],
    isInterface := false,
    fields := #[("fileInputStream", JV.null)],
    statics := #[],
    methods := #[
        ("mark_1", #["int"], false, m_mark_1), 
        ("markSupported_0", #[], false, m_markSupported_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("available_0", #[], false, m_available_0), 
        ("close_0", #[], false, m_close_0), 
        ("getChannel_0", #[], false, m_getChannel_0), 
        ("read_0", #[], false, m_read_0), 
        ("read_1", #["byteArr"], false, m_read_1), 
        ("read_3", #["byteArr", "int", "int"], false, m_read_3), 
        ("skip_1", #["long"], false, m_skip_1), 
        ("jinit_1", #["FileInputStream"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbFileInputStream


