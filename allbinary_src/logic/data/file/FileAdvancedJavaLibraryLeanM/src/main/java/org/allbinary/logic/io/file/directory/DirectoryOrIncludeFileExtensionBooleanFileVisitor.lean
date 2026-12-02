-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DirectoryOrIncludeFileExtensionBooleanFileVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
        return (JV.bool true)
    if JR.truth (<- JR.cor (<- JR.eq (<- JR.getField this "includesString") JV.null) (do pure (<- JR.ge (<- JR.call (<- JR.call l_file "getAbsolutePath_0" #[]) "indexOf_1" #[(<- JR.getField this "includesString")]) (JV.int 0)))) then
        return (<- JR.callSuper "IncludeFileExtensionsBooleanFileVisitor" this "visit_1" #[l_file])
    else
        return (JV.bool false)
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filterStringBasicArrayList : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "IncludeFileExtensionsBooleanFileVisitor" this #[l_filterStringBasicArrayList]
    let _ <- jfields this
    JR.setField this "includesString" JV.null
    pure this


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filterStringBasicArrayList : JV := (JR.arg jargs 0)
    let mut l_includesString : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "IncludeFileExtensionsBooleanFileVisitor" this #[l_filterStringBasicArrayList]
    let _ <- jfields this
    JR.setField this "includesString" l_includesString
    pure this

initialize JR.registerClass {
    name := "DirectoryOrIncludeFileExtensionBooleanFileVisitor",
    javaName := "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor",
    super := "IncludeFileExtensionsBooleanFileVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("includesString", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["AbFile"], false, m_visit_1), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1), 
        ("jinit_2", #["BasicArrayList", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DirectoryOrIncludeFileExtensionBooleanFileVisitor


