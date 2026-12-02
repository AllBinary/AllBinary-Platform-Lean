-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileFactory" "SINGLETON" (<- JR.new "FileFactory" #[(<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "getContext_0" #[])])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileFactory" "SINGLETON")


def m_isFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "context") "openFileInput_1" #[l_path])
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["FileNotFoundException"]) then
            let mut l_e : JV := jex0
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_getContext_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "context")


def m_getFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    return (<- JR.callStatic "AbFile" "createAbFileFromRawPath_1" #[l_filePath])


def m_getInstance_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_childFilePath : JV := (JR.arg jargs 1)
    return (<- JR.callStatic "AbFile" "createAbFileWithChild_2" #[l_file, l_childFilePath])


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_context : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "context" l_context
    pure this

initialize JR.registerClass {
    name := "FileFactory",
    javaName := "org.allbinary.logic.io.file.FileFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("context", JV.null)],
    statics := #[("SINGLETON", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isFile_1", #["String"], false, m_isFile_1), 
        ("getContext_0", #[], false, m_getContext_0), 
        ("getFile_1", #["String"], false, m_getFile_1), 
        ("getInstance_2", #["AbFile", "String"], false, m_getInstance_2), 
        ("jinit_1", #["Context"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileFactory


