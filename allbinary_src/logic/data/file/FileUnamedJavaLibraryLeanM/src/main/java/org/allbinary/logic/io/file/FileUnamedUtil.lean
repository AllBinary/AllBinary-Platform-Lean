-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FileUnamedUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FileUnamedUtil" "instance" (<- JR.new "FileUnamedUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FileUnamedUtil" "instance")


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_string : JV := (JR.arg jargs 0)
    let mut l_simplifiedString : JV := (<- JR.call l_string "toLowerCase_0" #[])
    l_simplifiedString := (<- JR.call l_simplifiedString "replace_2" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE"), (<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
    l_simplifiedString := (<- JR.call l_simplifiedString "replace_2" #[(<- JR.getField (<- JR.getField this "commonSeps") "DASH"), (<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
    return l_simplifiedString


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FileUnamedUtil",
    javaName := "org.allbinary.logic.io.file.FileUnamedUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonSeps", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_1", #["String"], false, m_process_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FileUnamedUtil


