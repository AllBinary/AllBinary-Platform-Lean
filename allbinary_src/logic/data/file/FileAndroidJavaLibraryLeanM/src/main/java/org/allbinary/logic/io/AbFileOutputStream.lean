-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbFileOutputStream

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createFromAbFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    return (<- JR.new "AbFileOutputStream" #[(<- JR.new "FileOutputStream" #[(<- JR.callStatic "AbFileNativeUtil" "get_1" #[l_file])])])


def m_createFromAbFileAppend_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_append : JV := (JR.arg jargs 1)
    return (<- JR.new "AbFileOutputStream" #[(<- JR.new "FileOutputStream" #[(<- JR.call l_file "getPath_0" #[])])])


def m_createFromFilePath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    return (<- JR.new "AbFileOutputStream" #[(<- JR.new "FileOutputStream" #[l_name])])


def m_createFromFilePathAppend_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_append : JV := (JR.arg jargs 1)
    return (<- JR.new "AbFileOutputStream" #[(<- JR.new "FileOutputStream" #[l_name])])


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "fileOutputStream") "close_0" #[])
    pure JV.null


def m_getChannel_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "fileOutputStream") "getChannel_0" #[])


def m_write_1_byteArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buffer : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "fileOutputStream") "write_1" #[l_buffer])
    pure JV.null


def m_write_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_buffer : JV := (JR.arg jargs 0)
    let mut l_offset : JV := (JR.asI (JR.arg jargs 1))
    let mut l_count : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.call (<- JR.getField this "fileOutputStream") "write_3" #[l_buffer, l_offset, l_count])
    pure JV.null


def m_write_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_b : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "fileOutputStream") "write_1" #[l_b])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileOutputStream : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "OutputStream" this #[]
    let _ <- jfields this
    JR.setField this "fileOutputStream" l_fileOutputStream
    pure this

initialize JR.registerClass {
    name := "AbFileOutputStream",
    javaName := "org.allbinary.logic.io.AbFileOutputStream",
    super := "OutputStream",
    interfaces := #[],
    isInterface := false,
    fields := #[("fileOutputStream", JV.null)],
    statics := #[],
    methods := #[
        ("createFromAbFile_1", #["AbFile"], true, m_createFromAbFile_1), 
        ("createFromAbFileAppend_2", #["AbFile", "boolean"], true, m_createFromAbFileAppend_2), 
        ("createFromFilePath_1", #["String"], true, m_createFromFilePath_1), 
        ("createFromFilePathAppend_2", #["String", "boolean"], true, m_createFromFilePathAppend_2), 
        ("close_0", #[], false, m_close_0), 
        ("getChannel_0", #[], false, m_getChannel_0), 
        ("write_1", #["byteArr"], false, m_write_1_byteArr), 
        ("write_3", #["byteArr", "int", "int"], false, m_write_3), 
        ("write_1", #["int"], false, m_write_1_int), 
        ("jinit_1", #["FileOutputStream"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbFileOutputStream


