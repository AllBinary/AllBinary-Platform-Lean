-- Generated Code Do Not Modify
-- package org.allbinary.java.runtime.process.git
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GitProcessHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "trackedStrings" (<- JR.callStatic "TrackedStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GitProcessHelper" "instance" (<- JR.new "GitProcessHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GitProcessHelper" "instance")


def m_trackedFiles_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootAsString : JV := (JR.arg jargs 0)
    let mut l_pathspec : JV := (JR.arg jargs 1)
    return (<- JR.call this "trackedFiles_3" #[l_rootAsString, l_pathspec, (JV.str ".java")])


def m_trackedFiles_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rootAsString : JV := (JR.arg jargs 0)
    let mut l_pathspec : JV := (JR.arg jargs 1)
    let mut l_suffix : JV := (JR.arg jargs 2)
    let mut l_process : JV := (<- JR.call (<- JR.call (<- JR.new "ProcessBuilder" #[(<- JR.getField (<- JR.getField this "trackedStrings") "GIT_COMMAND"), (<- JR.getField (<- JR.getField this "trackedStrings") "CHANGE_DIRECTORY_OPTION"), l_rootAsString, (<- JR.getField (<- JR.getField this "trackedStrings") "LIST_FILES_COMMAND"), (<- JR.getField (<- JR.getField this "trackedStrings") "SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE"), (<- JR.getField (<- JR.getField this "trackedStrings") "PATHSPEC_SEPARATOR"), l_pathspec]) "redirectError_1" #[(<- JR.getField (<- JR.getStatic "ProcessBuilder" "Redirect") "INHERIT")]) "start_0" #[])
    let mut l_output : JV := (<- JR.call (<- JR.call l_process "getInputStream_0" #[]) "readAllBytes_0" #[])
    let mut l_exitCode : JV := (JR.asI (<- JR.call l_process "waitFor_0" #[]))
    if JR.truth (<- JR.ne l_exitCode (JV.int 0)) then
        throw (<- JR.new "IllegalStateException" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "git ls-files failed for ")]) "append_1" #[l_rootAsString]) "append_1" #[(JV.str " with exit code ")]) "appendint_1" #[l_exitCode]) "toString_0" #[])])
    let mut l_files : JV := (<- JR.new "ArrayList" #[])
    let mut l_start : JV := (JR.asI (JV.int 0))
    let mut l_relativePath : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_output))) then break
            if JR.truth (<- JR.eq (JR.toI (<- JR.aget l_output l_index)) (JV.int 0)) then
                l_relativePath := (<- JR.new "String" #[l_output, l_start, (<- JR.sub l_index l_start), (<- JR.getStatic "StandardCharsets" "UTF_8")])
                if JR.truth (<- JR.call l_relativePath "endsWith_1" #[l_suffix]) then
                    let _ := (<- JR.call l_files "add_1" #[l_relativePath])
                    pure ()
                l_start := (JR.asI (<- JR.add l_index (JV.int 1)))
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_files


def m_isTracked_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    try
        let mut l_nativeFile : JV := (<- JR.callStatic "AbFileNativeUtil" "get_1" #[l_file])
        let mut l_parentFile : JV := (<- JR.call l_nativeFile "getParentFile_0" #[])
        let mut l_process : JV := (<- JR.call (<- JR.call (<- JR.new "ProcessBuilder" #[(<- JR.getField (<- JR.getField this "trackedStrings") "GIT_COMMAND"), (<- JR.getField (<- JR.getField this "trackedStrings") "CHANGE_DIRECTORY_OPTION"), (<- JR.call l_parentFile "getPath_0" #[]), (<- JR.getField (<- JR.getField this "trackedStrings") "LIST_FILES_COMMAND"), (<- JR.getField (<- JR.getField this "trackedStrings") "ERROR_UNMATCH_OPTION"), (<- JR.getField (<- JR.getField this "trackedStrings") "PATHSPEC_SEPARATOR"), (<- JR.call l_nativeFile "getName_0" #[])]) "redirectErrorStream_1" #[(JV.bool true)]) "start_0" #[])
        let _ := (<- JR.call (<- JR.call l_process "getInputStream_0" #[]) "readAllBytes_0" #[])
        return (<- JR.eq (<- JR.call l_process "waitFor_0" #[]) (JV.int 0))
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            return (JV.bool false)
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_THIS_IS_SLOW : JV := (JV.str "This is slow consider path exclusion instead")
    let _ := (<- JR.call l_logUtil "putF_3" #[l_THIS_IS_SLOW, this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GitProcessHelper",
    javaName := "org.allbinary.java.runtime.process.git.GitProcessHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("trackedStrings", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("trackedFiles_2", #["String", "String"], false, m_trackedFiles_2), 
        ("trackedFiles_3", #["String", "String", "String"], false, m_trackedFiles_3), 
        ("isTracked_1", #["AbFile"], false, m_isTracked_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GitProcessHelper


