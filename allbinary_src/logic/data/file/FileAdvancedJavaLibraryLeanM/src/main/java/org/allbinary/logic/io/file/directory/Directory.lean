-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Directory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "Directory" "instance" (<- JR.new "Directory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Directory" "instance")


def m_create_1_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_directoryAbPath : JV := (JR.arg jargs 0)
    return (<- JR.call this "create_1" #[(<- JR.call l_directoryAbPath "toFileSystemString_0" #[])])


def m_remove_1_AbPath (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_existingDirectoryAbPath : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "remove_1" #[(<- JR.call l_existingDirectoryAbPath "toFileSystemString_0" #[])])
    pure JV.null


def m_create_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_directory : JV := (JR.arg jargs 0)
    try
        let mut l_directoryFile : JV := (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "getInstance_1" #[l_directory])
        if JR.truth (JR.not (<- JR.call l_directoryFile "isDirectory_0" #[])) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Creating Directories: ") l_directory), this, (JV.str "create")])
            if JR.truth (JR.not (<- JR.call l_directoryFile "mkdirs_0" #[])) then
                return (JV.bool false)
            pure ()
        return (JV.bool true)
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.concat (JV.str "Error Creating Directories: ") l_directory), this, (JV.str "create"), l_e])
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def m_remove_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_existingDirectory : JV := (JR.arg jargs 0)
    let mut l_existingDirectoryFile : JV := (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "getInstance_1" #[l_existingDirectory])
    if JR.truth (<- JR.call l_existingDirectoryFile "isDirectory_0" #[]) then
        if JR.truth (<- JR.gt (<- JR.alen (<- JR.call l_existingDirectoryFile "list_0" #[])) (JV.int 0)) then
            throw (<- JR.new "Exception" #[(<- JR.concat (<- JR.concat (JV.str "Did not remove category: ") l_existingDirectory) (JV.str " because files exist"))])
        else
            if JR.truth (<- JR.call l_existingDirectoryFile "delete_0" #[]) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Successfully Removed: ") l_existingDirectory), (JV.str "Directory"), (JV.str "remove")])
                pure ()
        pure ()
    else
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "Category Directory Is Missing:") l_existingDirectory)])
    pure JV.null


def m_search_2_FileFilter_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileFilter : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    return (<- JR.call this "search_3" #[l_fileFilter, l_file, (JV.bool false)])


def m_search_3_FileFilter_AbFile_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileFilter : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    let mut l_isRecursiveSearch : JV := (JR.arg jargs 2)
    let mut l_fileList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_recursiveFileList : JV := JV.null
    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
        let mut l_fileArray : JV := (<- JR.call l_file "listFilesFileFilter_1" #[l_fileFilter])
        if JR.truth (<- JR.eq l_fileArray JV.null) then
            return l_fileList
        let mut l_files : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFiles_1" #[l_fileArray])
        if JR.truth (<- JR.eq l_files JV.null) then
            return l_fileList
        let mut l_size : JV := (JR.asI (<- JR.alen l_files))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call l_fileList "add_1" #[(<- JR.aget l_files l_index)])
                if JR.truth l_isRecursiveSearch then
                    l_recursiveFileList := (<- JR.call this "search_3" #[l_fileFilter, (<- JR.aget l_files l_index), l_isRecursiveSearch])
                    let _ := (<- JR.call l_fileList "addAllList_1" #[l_recursiveFileList])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_fileList


def m_search_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    return (<- JR.call this "search_2" #[l_file, (JV.bool false)])


def m_search_2_AbFile_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_isRecursiveSearch : JV := (JR.arg jargs 1)
    let mut l_fileList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_recursiveFileList : JV := JV.null
    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
        let mut l_fileArray : JV := (<- JR.call l_file "listFiles_0" #[])
        if JR.truth (<- JR.eq l_fileArray JV.null) then
            return l_fileList
        let mut l_files : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFiles_1" #[l_fileArray])
        if JR.truth (<- JR.eq l_files JV.null) then
            return l_fileList
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_files))) then break
                let _ := (<- JR.call l_fileList "add_1" #[(<- JR.aget l_files l_index)])
                if JR.truth l_isRecursiveSearch then
                    l_recursiveFileList := (<- JR.call this "search_2" #[(<- JR.aget l_files l_index), l_isRecursiveSearch])
                    let _ := (<- JR.call l_fileList "addAllList_1" #[l_recursiveFileList])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_fileList


def m_search_2_String_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchValue : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    return (<- JR.call this "search_3" #[l_searchValue, l_file, (JV.bool false)])


def m_search_3_String_AbFile_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_searchValue : JV := (JR.arg jargs 0)
    let mut l_file : JV := (JR.arg jargs 1)
    let mut l_isRecursiveSearch : JV := (JR.arg jargs 2)
    let mut l_fileList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_recursiveFileList : JV := JV.null
    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
        let mut l_fileArray : JV := (<- JR.call l_file "listFiles_0" #[])
        if JR.truth (<- JR.eq l_fileArray JV.null) then
            return l_fileList
        let mut l_files : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFiles_1" #[l_fileArray])
        if JR.truth (<- JR.eq l_files JV.null) then
            return l_fileList
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_files))) then break
                if JR.truth (<- JR.ge (<- JR.call (<- JR.call (<- JR.aget l_files l_index) "getPath_0" #[]) "indexOf_1" #[l_searchValue]) (JV.int 0)) then
                    let _ := (<- JR.call l_fileList "add_1" #[(<- JR.aget l_files l_index)])
                    pure ()
                if JR.truth l_isRecursiveSearch then
                    l_recursiveFileList := (<- JR.call this "search_3" #[l_searchValue, (<- JR.aget l_files l_index), l_isRecursiveSearch])
                    let _ := (<- JR.call l_fileList "addAllList_1" #[l_recursiveFileList])
                    pure ()
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_fileList


def m_search_2_int_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    let mut l_file : JV := (JR.arg jargs 1)
    return (<- JR.call this "search_3" #[l_level, l_file, (JV.bool false)])


def m_search_3_int_AbFile_boolean (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_level : JV := (JR.asI (JR.arg jargs 0))
    let mut l_file : JV := (JR.arg jargs 1)
    let mut l_isRecursiveSearch : JV := (JR.arg jargs 2)
    let mut l_fileList : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_recursiveFileList : JV := JV.null
    if JR.truth (<- JR.call l_file "isDirectory_0" #[]) then
        let mut l_fileArray : JV := (<- JR.call l_file "listFiles_0" #[])
        if JR.truth (<- JR.eq l_fileArray JV.null) then
            return l_fileList
        let mut l_files : JV := (<- JR.callStatic "FileWrapperUtil" "wrapFiles_1" #[l_fileArray])
        if JR.truth (<- JR.eq l_files JV.null) then
            return l_fileList
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_files))) then break
                let _ := (<- JR.call l_fileList "add_1" #[(<- JR.aget l_files l_index)])
                if JR.truth (<- JR.le l_level (JV.int 0)) then
                    return l_fileList
                l_recursiveFileList := (<- JR.call this "search_3" #[(<- JR.sub l_level (JV.int 1)), (<- JR.aget l_files l_index), l_isRecursiveSearch])
                let _ := (<- JR.call l_fileList "addAllList_1" #[l_recursiveFileList])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    return l_fileList


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Directory",
    javaName := "org.allbinary.logic.io.file.directory.Directory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_1", #["AbPath"], false, m_create_1_AbPath), 
        ("remove_1", #["AbPath"], false, m_remove_1_AbPath), 
        ("create_1", #["String"], false, m_create_1_String), 
        ("remove_1", #["String"], false, m_remove_1_String), 
        ("search_2", #["FileFilter", "AbFile"], false, m_search_2_FileFilter_AbFile), 
        ("search_3", #["FileFilter", "AbFile", "boolean"], false, m_search_3_FileFilter_AbFile_boolean), 
        ("search_1", #["AbFile"], false, m_search_1), 
        ("search_2", #["AbFile", "boolean"], false, m_search_2_AbFile_boolean), 
        ("search_2", #["String", "AbFile"], false, m_search_2_String_AbFile), 
        ("search_3", #["String", "AbFile", "boolean"], false, m_search_3_String_AbFile_boolean), 
        ("search_2", #["int", "AbFile"], false, m_search_2_int_AbFile), 
        ("search_3", #["int", "AbFile", "boolean"], false, m_search_3_int_AbFile_boolean), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Directory


