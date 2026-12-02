-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DirectoryBooleanFileVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    return (<- JR.call this "visit_1" #[l_anyType])


def m_visit_1_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
        return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DirectoryBooleanFileVisitor",
    javaName := "org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor",
    super := "Object",
    interfaces := #["VisitorInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_1", #["Any"], false, m_visit_1_Any), 
        ("visit_1", #["AbFile"], false, m_visit_1_AbFile), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DirectoryBooleanFileVisitor


