-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SubDirectory

def jfields (this : JV) : JM JV := do
    JR.setField this "directory" (<- JR.callStatic "Directory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SubDirectory" "instance" (<- JR.new "SubDirectory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SubDirectory" "instance")


def m_search_2_FileFilter_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileFilter : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getField this "directory") "search_3" #[l_fileFilter, l_file, (JV.bool true)])


def m_search_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    return (<- JR.call (<- JR.getField this "directory") "search_2" #[l_file, (JV.bool true)])


def m_search_2_String_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchValue : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getField this "directory") "search_3" #[l_searchValue, l_file, (JV.bool true)])


def m_search_2_int_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    let mut l_file : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.getField this "directory") "search_3" #[l_level, l_file, (JV.bool true)])


def m_toString_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_files : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_NEW_LINE : JV := (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")
    let mut l_size : JV := (JR.asI (<- JR.call l_files "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_file : JV := (<- JR.call l_files "get_1" #[l_index])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_NEW_LINE])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SubDirectory",
    javaName := "org.allbinary.logic.io.file.directory.SubDirectory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("directory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("search_2", #["FileFilter", "AbFile"], false, m_search_2_FileFilter_AbFile), 
        ("search_1", #["AbFile"], false, m_search_1), 
        ("search_2", #["String", "AbFile"], false, m_search_2_String_AbFile), 
        ("search_2", #["int", "AbFile"], false, m_search_2_int_AbFile), 
        ("toString_1", #["BasicArrayList"], true, m_toString_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SubDirectory


