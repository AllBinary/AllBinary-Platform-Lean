-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.filter
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicFileFilterUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_extension : JV := (JR.arg jargs 0)
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[l_extension])
    let mut l_includeFileExtensionsBooleanFileVisitor : JV := (<- JR.new "IncludeFileExtensionsBooleanFileVisitor" #[l_vector])
    return (<- JR.new "VisitorFileFilter" #[l_includeFileExtensionsBooleanFileVisitor])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicFileFilterUtil",
    javaName := "org.allbinary.logic.io.file.filter.BasicFileFilterUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["String"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicFileFilterUtil


