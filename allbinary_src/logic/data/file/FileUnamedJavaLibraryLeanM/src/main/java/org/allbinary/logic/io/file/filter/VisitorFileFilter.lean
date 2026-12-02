-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.filter
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VisitorFileFilter

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_accept_1_File (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_abFile : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFile_1" #[l_file])
    let mut l_isFileAcceptable : JV := (<- JR.call ((<- JR.call (<- JR.getField this "booleanVisitorInterface") "visit_1" #[l_abFile])) "booleanValue_0" #[])
    return (<- JR.cor l_isFileAcceptable (do pure (<- JR.call l_file "isDirectory_0" #[])))


def m_accept_1_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_isFileAcceptable : JV := (<- JR.call ((<- JR.call (<- JR.getField this "booleanVisitorInterface") "visit_1" #[l_file])) "booleanValue_0" #[])
    return (<- JR.cor l_isFileAcceptable (do pure (<- JR.call l_file "isDirectory_0" #[])))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_booleanVisitorInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "booleanVisitorInterface" l_booleanVisitorInterface
    pure this

initialize JR.registerClass {
    name := "VisitorFileFilter",
    javaName := "org.allbinary.logic.io.file.filter.VisitorFileFilter",
    super := "Object",
    interfaces := #["FileFilter"],
    isInterface := false,
    fields := #[("booleanVisitorInterface", JV.null)],
    statics := #[],
    methods := #[
        ("accept_1", #["File"], false, m_accept_1_File), 
        ("accept_1", #["AbFile"], false, m_accept_1_AbFile), 
        ("jinit_1", #["VisitorInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VisitorFileFilter


