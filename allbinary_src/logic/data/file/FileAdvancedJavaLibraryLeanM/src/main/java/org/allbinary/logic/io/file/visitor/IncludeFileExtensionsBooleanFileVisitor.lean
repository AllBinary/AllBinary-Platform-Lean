-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.visitor
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_IncludeFileExtensionsBooleanFileVisitor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "IncludeFileExtensionsBooleanFileVisitor" "getFilterStringBasicArrayList_0" #[]) "size_0" #[]) (JV.int 0)) then
        return (JV.bool false)
    return (<- JR.callSuper "BooleanFileVisitor" this "visit_1" #[l_file])


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_fileNameString : JV := (JR.arg jargs 1)
    let mut l_fileNameAndExtension : JV := (<- JR.call l_file "getPath_0" #[])
    if JR.truth (<- JR.gt (<- JR.call l_fileNameAndExtension "length_0" #[]) (<- JR.call l_fileNameString "length_0" #[])) then
        let mut l_startIndex : JV := (JR.asI (<- JR.sub (<- JR.call l_fileNameAndExtension "length_0" #[]) (<- JR.call l_fileNameString "length_0" #[])))
        let mut l_fileName : JV := (<- JR.call l_fileNameAndExtension "substring_1" #[l_startIndex])
        if JR.truth (<- JR.eq (<- JR.call l_fileName "compareTo_1" #[l_fileNameString]) (JV.int 0)) then
            return (JV.bool true)
        pure ()
    return (JV.bool false)


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filterStringBasicArrayList : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "BooleanFileVisitor" this #[l_filterStringBasicArrayList]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "IncludeFileExtensionsBooleanFileVisitor",
    javaName := "org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor",
    super := "BooleanFileVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("visit_1", #["AbFile"], false, m_visit_1), 
        ("visit_2", #["AbFile", "String"], false, m_visit_2), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_IncludeFileExtensionsBooleanFileVisitor


