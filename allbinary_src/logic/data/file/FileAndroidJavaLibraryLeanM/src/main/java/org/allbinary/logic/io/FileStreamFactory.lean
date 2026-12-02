-- Generated Code Do Not Modify
-- package org.allbinary.logic.io
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileStreamFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileStreamFactory" "SINGLETON" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.getStatic "FileStreamFactory" "SINGLETON") (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "FileStreamFactory" "SINGLETON" (<- JR.new "FileStreamFactory" #[(<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[])])
        pure ()
    return (<- JR.getStatic "FileStreamFactory" "SINGLETON")


def m_getFileInputStreamInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (JR.arg jargs 1)
    return (<- JR.new "AbFileInputStream" #[(<- JR.call (<- JR.call this "getContext_0" #[]) "openFileInput_1" #[l_fileName])])


def m_getFileOutputStreamInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (JR.arg jargs 1)
    let mut l_context : JV := (<- JR.call this "getContext_0" #[])
    let _ := (<- JR.call l_context "deleteFile_1" #[l_fileName])
    return (<- JR.new "AbFileOutputStream" #[(<- JR.call l_context "openFileOutput_2" #[l_fileName, (JV.int 0)])])


def m_delete_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_fileName : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.call this "getContext_0" #[]) "deleteFile_1" #[l_fileName])
    pure JV.null


def m_getContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "context")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "context" l_context
    pure this

initialize JR.registerClass {
    name := "FileStreamFactory",
    javaName := "org.allbinary.logic.io.FileStreamFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("context", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFileInputStreamInstance_2", #["String", "String"], false, m_getFileInputStreamInstance_2), 
        ("getFileOutputStreamInstance_2", #["String", "String"], false, m_getFileOutputStreamInstance_2), 
        ("delete_2", #["String", "String"], false, m_delete_2), 
        ("getContext_0", #[], false, m_getContext_0), 
        ("jinit_1", #["Context"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileStreamFactory


