-- Generated Code Do Not Modify
-- package org.allbinary.business.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WeblisketFinder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "subDirectory" (<- JR.callStatic "SubDirectory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WeblisketFinder" "instance" (<- JR.new "WeblisketFinder" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WeblisketFinder" "instance")


def m_findAll_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (JV.str "findAll")])
        return (<- JR.call (<- JR.getField this "subDirectory") "search_2" #[(<- JR.getStatic "WeblisketFinder" "KEY"), (<- JR.callStatic "AbFile" "createAbFile_1" #[l_path])])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "findAll"), l_e])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "findAll"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getInstallationPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    try
        let mut l_filePath : JV := (<- JR.call l_file "getPath_0" #[])
        let mut l_end : JV := (JR.asI (<- JR.call l_filePath "indexOf_1" #[(<- JR.getStatic "WeblisketFinder" "KEY")]))
        if JR.truth (<- JR.lt l_end (JV.int 0)) then
            return JV.null
        return (<- JR.call l_filePath "substring_2" #[(JV.int 0), l_end])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "PRELOADERERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getInstallationPath"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_vector : JV := (<- JR.call (<- JR.callStatic "WeblisketFinder" "getInstance_0" #[]) "findAll_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.call l_vector "size_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WeblisketFinder",
    javaName := "org.allbinary.business.init.WeblisketFinder",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("subDirectory", JV.null)],
    statics := #[("instance", JV.null), ("KEY", (JV.str "installerdata.dat"))],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("findAll_1", #["String"], false, m_findAll_1), 
        ("getInstallationPath_1", #["AbFile"], false, m_getInstallationPath_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WeblisketFinder


