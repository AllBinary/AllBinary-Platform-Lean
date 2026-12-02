-- Generated Code Do Not Modify
-- package org.allbinary.data.tree.dom
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileTableMapping

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getKey_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "file") "getPath_0" #[])


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePropertyVector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_filePropertyVector "add_1" #[(<- JR.call (<- JR.getField this "file") "getAbsolutePath_0" #[])])
    let _ := (<- JR.call l_filePropertyVector "add_1" #[(<- JR.call (<- JR.getField this "file") "getCanonicalPath_0" #[])])
    let _ := (<- JR.call l_filePropertyVector "add_1" #[(<- JR.call (<- JR.getField this "file") "getName_0" #[])])
    let _ := (<- JR.call l_filePropertyVector "add_1" #[(<- JR.call (<- JR.getField this "file") "getParent_0" #[])])
    let _ := (<- JR.call l_filePropertyVector "add_1" #[(<- JR.call (<- JR.getField this "file") "getPath_0" #[])])
    return l_filePropertyVector


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePropertyHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let mut l_pathData : JV := (<- JR.callStatic "AbPathData" "getInstance_0" #[])
    let mut l_pathUtil : JV := (<- JR.callStatic "PathUtil" "getInstance_0" #[])
    let mut l_rootFileName : JV := (<- JR.call l_pathData "getNameFromPath_1" #[(<- JR.call l_pathUtil "getWithoutExtension_1" #[(<- JR.call (<- JR.getField this "file") "getPath_0" #[])])])
    let mut l_fileData : JV := (<- JR.callStatic "FileData" "getInstance_0" #[])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "ROOT_NAME"), l_rootFileName])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "ISFILE"), (<- JR.call (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call (<- JR.getField this "file") "isFile_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "ISDIRECTORY"), (<- JR.call (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call (<- JR.getField this "file") "isDirectory_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "ISHIDDEN"), (<- JR.call (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call (<- JR.getField this "file") "isHidden_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "ISABSOLUTE"), (<- JR.call (<- JR.callStatic "Boolean" "valueOf_1" #[(<- JR.call (<- JR.getField this "file") "isAbsolute_0" #[])]) "toString_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "ABSOLUTE_PATH"), (<- JR.call (<- JR.getField this "file") "getAbsolutePath_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "CANONICAL_PATH"), (<- JR.call (<- JR.getField this "file") "getCanonicalPath_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "NAME"), (<- JR.call (<- JR.getField this "file") "getName_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "PARENT"), (<- JR.call (<- JR.getField this "file") "getParent_0" #[])])
    let _ := (<- JR.call l_filePropertyHashMap "put_2" #[(<- JR.getField l_fileData "PATH"), (<- JR.call (<- JR.getField this "file") "getPath_0" #[])])
    return l_filePropertyHashMap


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "file" l_file
    pure this

initialize JR.registerClass {
    name := "FileTableMapping",
    javaName := "org.allbinary.data.tree.dom.FileTableMapping",
    super := "Object",
    interfaces := #["TableMappingInterface"],
    isInterface := false,
    fields := #[("file", JV.null)],
    statics := #[],
    methods := #[
        ("getKey_0", #[], false, m_getKey_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("jinit_1", #["AbFile"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileTableMapping


