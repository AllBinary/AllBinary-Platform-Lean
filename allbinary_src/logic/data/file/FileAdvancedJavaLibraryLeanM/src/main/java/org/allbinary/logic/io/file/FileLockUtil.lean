-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileLockUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileLockUtil" "instance" (<- JR.new "FileLockUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileLockUtil" "instance")


def m_getAll_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    let mut l_isReturnOnFailure : JV := (JR.arg jargs 1)
    let mut l_fileLockVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_vector "size_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let mut l_file : JV := (<- JR.call l_vector "get_1" #[l_index])
            let mut l_fileLock : JV := (<- JR.call this "getLock_1" #[l_file])
            if JR.truth (<- JR.ne l_fileLock JV.null) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "File Lock Obtained: ") (<- JR.call l_file "getAbsolutePath_0" #[])), this, (JV.str "getAll")])
                let _ := (<- JR.call l_fileLockVector "add_1" #[l_fileLock])
                pure ()
            else
                if JR.truth l_isReturnOnFailure then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Total Locks Obtained: ") (<- JR.call l_fileLockVector "size_0" #[])), this, (JV.str "getAll")])
                    return l_fileLockVector
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Total Locks Obtained: ") (<- JR.call l_fileLockVector "size_0" #[])), this, (JV.str "getAll")])
    return l_fileLockVector


def m_getAllPossible_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    return (<- JR.call this "getAll_2" #[l_vector, (JV.bool false)])


def m_getAllOrNone_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (JR.arg jargs 0)
    let mut l_fileLockVector : JV := (<- JR.call this "getAll_2" #[l_vector, (JV.bool true)])
    if JR.truth (<- JR.ne (<- JR.call l_vector "size_0" #[]) (<- JR.call l_fileLockVector "size_0" #[])) then
        return (<- JR.new "BasicArrayListD" #[])
    else
        return l_fileLockVector
    pure JV.null


def m_getLock_1_AbFile (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    try
        return (<- JR.call this "getLock_1" #[(<- JR.callStatic "AbFileOutputStream" "createFromAbFileAppend_2" #[l_file, (JV.bool true)])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Exception returns null"), this, (JV.str "getLock"), l_e])
            return JV.null
        else
            throw jex0
    finally
        pure ()
    pure JV.null


def m_getLock_1_AbFileOutputStream (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileOutputStream : JV := (JR.arg jargs 0)
    try
        let mut l_fileLock : JV := (<- JR.call this "getLock_1" #[(<- JR.call l_fileOutputStream "getChannel_0" #[])])
        return l_fileLock
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Exception returns null"), this, (JV.str "getLock"), l_e])
            return JV.null
        else
            throw jex1
    finally
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Finally - Closing FileOutputStream"), this, (JV.str "getLock")])
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_fileOutputStream])
        pure ()
    pure JV.null


def m_getLock_1_FileChannel (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_fileChannel : JV := (JR.arg jargs 0)
    try
        let mut l_fileLock : JV := (<- JR.call l_fileChannel "tryLock_0" #[])
        return l_fileLock
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Exception returns null"), this, (JV.str "getLock"), l_e])
            return JV.null
        else
            throw jex2
    finally
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(JV.str "Finally - Closing FileChannel"), this, (JV.str "getLock")])
        let _ := (<- JR.call l_fileChannel "close_0" #[])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileLockUtil",
    javaName := "org.allbinary.logic.io.file.FileLockUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getAll_2", #["BasicArrayList", "boolean"], false, m_getAll_2), 
        ("getAllPossible_1", #["BasicArrayList"], false, m_getAllPossible_1), 
        ("getAllOrNone_1", #["BasicArrayList"], false, m_getAllOrNone_1), 
        ("getLock_1", #["AbFile"], false, m_getLock_1_AbFile), 
        ("getLock_1", #["AbFileOutputStream"], false, m_getLock_1_AbFileOutputStream), 
        ("getLock_1", #["FileChannel"], false, m_getLock_1_FileChannel), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileLockUtil


