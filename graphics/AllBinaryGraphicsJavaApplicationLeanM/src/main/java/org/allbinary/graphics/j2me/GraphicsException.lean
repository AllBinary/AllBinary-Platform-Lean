-- Generated Code Do Not Modify
-- package org.allbinary.graphics.j2me
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GraphicsException

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "guiLog" (<- JR.callStatic "GuiLog" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_3_String_Any_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_msg : JV := (JR.arg jargs 0)
    let mut l_obj : JV := (JR.arg jargs 1)
    let mut l_method : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Exception" this #[l_msg]
    let _ <- jfields this
    try
        let _ := (<- JR.call (<- JR.getField this "guiLog") "showDialog_1" #[l_msg])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[l_msg, l_obj, l_method, this])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            pure ()
        else
            throw jex0
    pure this


def jinit_3_String_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_msg : JV := (JR.arg jargs 0)
    let mut l_className : JV := (JR.arg jargs 1)
    let mut l_method : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Exception" this #[l_msg]
    let _ <- jfields this
    try
        let _ := (<- JR.call (<- JR.getField this "guiLog") "showDialog_1" #[l_msg])
        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[l_msg, l_className, l_method, this])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            pure ()
        else
            throw jex1
    pure this

initialize JR.registerClass {
    name := "GraphicsException",
    javaName := "org.allbinary.graphics.j2me.GraphicsException",
    super := "Exception",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("guiLog", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_3", #["String", "Any", "String"], false, jinit_3_String_Any_String), 
        ("jinit_3", #["String", "String", "String"], false, jinit_3_String_String_String)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GraphicsException


