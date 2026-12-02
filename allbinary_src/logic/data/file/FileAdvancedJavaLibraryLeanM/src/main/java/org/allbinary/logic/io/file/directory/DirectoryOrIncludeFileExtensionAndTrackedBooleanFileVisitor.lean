-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file.directory
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor

def jfields (this : JV) : JM JV := do
    JR.setField this "trackedStrings" (<- JR.callStatic "TrackedStrings" "getInstance_0" #[])
    JR.setField this "gitProcessHelper" (<- JR.callStatic "GitProcessHelper" "getInstance_0" #[])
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


def m_visit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_fileNameString : JV := (JR.arg jargs 1)
    let mut l_filePath : JV := (<- JR.call l_file "getPath_0" #[])
    if JR.truth (<- JR.callSuper "IncludeFileExtensionsBooleanFileVisitor" this "visit_2" #[l_file, l_fileNameString]) then
        if JR.truth (JR.not ((<- JR.cor (<- JR.cor (<- JR.call l_filePath "contains_1" #[(<- JR.getField (<- JR.getField this "trackedStrings") "APPLICATION")]) (do pure (<- JR.call l_filePath "contains_1" #[(<- JR.getField (<- JR.getField this "trackedStrings") "APP")]))) (do pure (<- JR.call l_filePath "contains_1" #[(<- JR.getField (<- JR.getField this "trackedStrings") "HTML_TEMP")]))))) then
            if JR.truth (JR.not ((<- JR.cor (<- JR.call l_filePath "contains_1" #[(<- JR.getField (<- JR.getField this "trackedStrings") "TARGET_PATH_WINDOWS")]) (do pure (<- JR.call l_filePath "contains_1" #[(<- JR.getField (<- JR.getField this "trackedStrings") "TARGET_PATH_UNIX")]))))) then
                if JR.truth (<- JR.call (<- JR.getField this "gitProcessHelper") "isTracked_1" #[l_file]) then
                    return (JV.bool true)
                else
                    pure ()
                pure ()
            else
                pure ()
            pure ()
        else
            pure ()
        pure ()
    return (JV.bool false)


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let mut l_commonFileStrings : JV := (<- JR.callStatic "CommonDataFileStrings" "getInstance_0" #[])
    let mut l_list : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_list "add_1" #[(<- JR.getField l_commonFileStrings "JAVA")])
    let mut l_filePath : JV := (JV.str "G:\\mnt\\bc\\mydev\\games\\ZeptoRacer\\platform\\j2se\\ZeptoRacerStaticPathsJ2SEM\\target\\dependency\\org\\allbinary\\logic\\system\\security\\licensing\\ZeptoRacerPCClientInformation.java")
    let mut l_result : JV := (<- JR.call (<- JR.new "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor" #[l_list]) "visit_1" #[(<- JR.callStatic "AbFile" "createAbFileFromRawPath_1" #[l_filePath])])
    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat l_filePath (JV.str " is Tracked: ")) l_result)])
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
    name := "DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor",
    javaName := "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor",
    super := "IncludeFileExtensionsBooleanFileVisitor",
    interfaces := #[],
    isInterface := false,
    fields := #[("trackedStrings", JV.null), ("gitProcessHelper", JV.null), ("includesString", JV.null)],
    statics := #[],
    methods := #[
        ("visit_1", #["AbFile"], false, m_visit_1), 
        ("visit_2", #["AbFile", "String"], false, m_visit_2), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_1", #["BasicArrayList"], false, jinit_1), 
        ("jinit_2", #["BasicArrayList", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor


