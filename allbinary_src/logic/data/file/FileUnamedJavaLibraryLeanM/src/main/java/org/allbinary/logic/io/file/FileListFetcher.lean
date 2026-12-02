-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileListFetcher

def jfields (this : JV) : JM JV := do
    JR.setField this "subDirectory" (<- JR.callStatic "SubDirectory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileListFetcher" "instance" (<- JR.new "FileListFetcher" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileListFetcher" "instance")


def m_getFiles_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    try
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_1" #[(<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex0
    return JV.null


def m_getFiles_2_String_StringArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_includeExtensions : JV := (JR.arg jargs 1)
    try
        let mut l_includeExtensionBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_includeExtensions))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_includeExtensionBasicArrayList "add_1" #[(<- JR.aget l_includeExtensions l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_visitorFileFilter : JV := (<- JR.new "VisitorFileFilter" #[(<- JR.new "DirectoryOrIncludeFileExtensionBooleanFileVisitor" #[l_includeExtensionBasicArrayList])])
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[l_visitorFileFilter, (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex1
    return JV.null


def m_getFiles_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_includeExtension : JV := (JR.arg jargs 1)
    try
        let mut l_includeExtensionBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_includeExtensionBasicArrayList "add_1" #[l_includeExtension])
        let mut l_visitorFileFilter : JV := (<- JR.new "VisitorFileFilter" #[(<- JR.new "DirectoryOrIncludeFileExtensionBooleanFileVisitor" #[l_includeExtensionBasicArrayList])])
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[l_visitorFileFilter, (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex2
    return JV.null


def m_getFiles_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_pathIncludes : JV := (JR.arg jargs 1)
    let mut l_includeExtension : JV := (JR.arg jargs 2)
    try
        let mut l_includeExtensionBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_includeExtensionBasicArrayList "add_1" #[l_includeExtension])
        let mut l_visitorFileFilter : JV := (<- JR.new "VisitorFileFilter" #[(<- JR.new "DirectoryOrIncludeFileExtensionBooleanFileVisitor" #[l_includeExtensionBasicArrayList, l_pathIncludes])])
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[l_visitorFileFilter, (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex3
    return JV.null


def m_getTrackedFiles_2_String_StringArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_includeExtensions : JV := (JR.arg jargs 1)
    try
        let mut l_includeExtensionBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_size : JV := (JR.asI (<- JR.alen l_includeExtensions))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_includeExtensionBasicArrayList "add_1" #[(<- JR.aget l_includeExtensions l_index)])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_visitorFileFilter : JV := (<- JR.new "VisitorFileFilter" #[(<- JR.new "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" #[l_includeExtensionBasicArrayList])])
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[l_visitorFileFilter, (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex4
    return JV.null


def m_getTrackedFiles_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    let mut l_includeExtension : JV := (JR.arg jargs 1)
    try
        let mut l_includeExtensionBasicArrayList : JV := (<- JR.new "BasicArrayListD" #[])
        let _ := (<- JR.call l_includeExtensionBasicArrayList "add_1" #[l_includeExtension])
        let mut l_visitorFileFilter : JV := (<- JR.new "VisitorFileFilter" #[(<- JR.new "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" #[l_includeExtensionBasicArrayList])])
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[l_visitorFileFilter, (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex5
    return JV.null


def m_getDirectories_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    try
        let mut l_visitorFileFilter : JV := (<- JR.new "VisitorFileFilter" #[(<- JR.new "DirectoryBooleanFileVisitor" #[])])
        let mut l_files : JV := (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[l_visitorFileFilter, (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
        return l_files
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Error: ") l_e) (JV.str "\nMsg: ")) (<- JR.call l_e "getMessage_0" #[]))])
            pure ()
        else
            throw jex6
    return JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileListFetcher",
    javaName := "org.allbinary.logic.io.file.FileListFetcher",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("subDirectory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getFiles_1", #["String"], false, m_getFiles_1), 
        ("getFiles_2", #["String", "StringArr"], false, m_getFiles_2_String_StringArr), 
        ("getFiles_2", #["String", "String"], false, m_getFiles_2_String_String), 
        ("getFiles_3", #["String", "String", "String"], false, m_getFiles_3), 
        ("getTrackedFiles_2", #["String", "StringArr"], false, m_getTrackedFiles_2_String_StringArr), 
        ("getTrackedFiles_2", #["String", "String"], false, m_getTrackedFiles_2_String_String), 
        ("getDirectories_1", #["String"], false, m_getDirectories_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileListFetcher


