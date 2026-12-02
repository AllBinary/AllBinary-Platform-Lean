-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileData

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "FILE_NAME")
    JR.setField this "ISFILE" (JV.str "FILE_ISFILE")
    JR.setField this "ISDIRECTORY" (JV.str "FILE_ISDIRECTORY")
    JR.setField this "ISHIDDEN" (JV.str "FILE_ISHIDDEN")
    JR.setField this "ISABSOLUTE" (JV.str "FILE_ISABSOLUTE")
    JR.setField this "ROOT_NAME" (JV.str "FILE_ROOT_NAME")
    JR.setField this "PATH" (JV.str "FILE_PATH")
    JR.setField this "ABSOLUTE_PATH" (JV.str "FILE_ABSOLUTE_PATH")
    JR.setField this "CANONICAL_PATH" (JV.str "FILE_CANONICAL_PATH")
    JR.setField this "PARENT" (JV.str "FILE_PARENT")
    JR.setField this "MINLEN" (JR.asI (JV.int 1))
    JR.setField this "MAXLEN" (JR.asI (JV.int 120))
    JR.setField this "MAXIMAGEFILESIZE" (JR.asI (JV.int 1048576))
    JR.setField this "MINIMAGEFILESIZE" (JR.asI (JV.int 32))
    JR.setField this "MAXDOWNLOADABLEFILESIZE" (JR.asI (<- JR.mul (JV.int 1048576) (JV.int 20)))
    JR.setField this "MINDOWNLOADABLEFILESIZE" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileData" "instance" (<- JR.new "FileData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileData",
    javaName := "org.allbinary.logic.io.file.FileData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("ISFILE", JV.null), ("ISDIRECTORY", JV.null), ("ISHIDDEN", JV.null), ("ISABSOLUTE", JV.null), ("ROOT_NAME", JV.null), ("PATH", JV.null), ("ABSOLUTE_PATH", JV.null), ("CANONICAL_PATH", JV.null), ("PARENT", JV.null), ("MINLEN", (JV.int 0)), ("MAXLEN", (JV.int 0)), ("MAXIMAGEFILESIZE", (JV.int 0)), ("MINIMAGEFILESIZE", (JV.int 0)), ("MAXDOWNLOADABLEFILESIZE", (JV.int 0)), ("MINDOWNLOADABLEFILESIZE", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileData


