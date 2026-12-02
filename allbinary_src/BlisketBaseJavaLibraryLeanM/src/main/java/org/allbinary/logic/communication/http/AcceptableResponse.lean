-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AcceptableResponse

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_candidate : JV := (JR.arg jargs 0)
    let mut l_tagName : JV := (JR.arg jargs 1)
    let mut l_index : JV := (JR.asI (JR.arg jargs 2))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_tagName, this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    let mut l_acceptableResponseUtil : JV := (<- JR.callStatic "AcceptableResponseUtil" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField l_acceptableResponseUtil "candidateVector") "addAt_2" #[l_index, l_candidate])
    let _ := (<- JR.call (<- JR.getField l_acceptableResponseUtil "tagNameVector") "addAt_2" #[l_index, l_tagName])
    pure this

initialize JR.registerClass {
    name := "AcceptableResponse",
    javaName := "org.allbinary.logic.communication.http.AcceptableResponse",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["String", "String", "int"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AcceptableResponse


