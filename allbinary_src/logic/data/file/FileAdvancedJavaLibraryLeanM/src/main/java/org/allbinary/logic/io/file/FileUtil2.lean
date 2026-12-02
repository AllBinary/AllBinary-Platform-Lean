-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileUtil2

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "streamUtil" (<- JR.callStatic "StreamUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileUtil2" "instance" (<- JR.new "FileUtil2" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileUtil2" "instance")


def m_loadFileAsList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_file : JV := (JR.arg jargs 0)
    let mut l_max : JV := (JR.asI (JR.arg jargs 1))
    let mut l_byteArray1 : JV := (JR.arg jargs 2)
    let mut l_inputStream : JV := JV.null
    try
        l_inputStream := (<- JR.callStatic "AbFileInputStream" "createFromAbFile_1" #[l_file])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "ADD"), l_e])
            pure ()
        else
            throw jex0
    return (<- JR.call (<- JR.callStatic "SimpleFileUtil" "getInstance_0" #[]) "loadFileAsList_3" #[l_inputStream, l_max, l_byteArray1])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileUtil2",
    javaName := "org.allbinary.logic.io.file.FileUtil2",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("streamUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("loadFileAsList_3", #["AbFile", "int", "byteArr"], false, m_loadFileAsList_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileUtil2


