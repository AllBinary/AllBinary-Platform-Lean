-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DirectoryFileVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_accept_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_arg0 : JV := (JR.arg jargs 0)
    return (<- JR.call ((<- JR.call this "visit_1" #[l_arg0])) "booleanValue_0" #[])


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_file : JV := l_anyType
    let mut l_index : JV := (JR.asI (JV.int 1))
    let mut l_aFile : JV := (<- JR.call l_file "getParentFile_0" #[])
    repeat
        l_aFile := (<- JR.call l_aFile "getParentFile_0" #[])
        
        if !(JR.truth (<- JR.ne (l_aFile) JV.null)) then break
        l_index := (JR.inc l_index)
        pure ()
    if JR.truth (<- JR.cand (<- JR.call l_file "isDirectory_0" #[]) (do pure (<- JR.lt l_index (JV.int 5)))) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DirectoryFileVisitor",
    javaName := "org.allbinary.logic.io.file.directory.DirectoryFileVisitor",
    super := "Object",
    interfaces := #["VisitorInterface", "FileFilter"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("accept_1", #["File"], false, m_accept_1), 
        ("visit_1", #["Any"], false, m_visit_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DirectoryFileVisitor


