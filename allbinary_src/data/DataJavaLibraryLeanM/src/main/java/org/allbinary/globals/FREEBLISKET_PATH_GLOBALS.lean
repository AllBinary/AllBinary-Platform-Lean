-- Generated Code Do Not Modify
-- package org.allbinary.globals
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FREEBLISKET_PATH_GLOBALS

def jfields (this : JV) : JM JV := do
    JR.setField this "TEMPLATEPATH" (<- JR.concat (JV.str "template") (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"))
    JR.setField this "STYLEPATH" (<- JR.concat (<- JR.concat (<- JR.getField this "TEMPLATEPATH") (JV.str "style")) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"))
    JR.setField this "THEMEPATH" (<- JR.concat (<- JR.concat (<- JR.getField this "STYLEPATH") (JV.str "theme")) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"))
    JR.setField this "DBINITPATH" (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH") (JV.str "db")) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"))
    JR.setField this "LINEDATAPATH" (<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH") (JV.str "lineData")) (<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"))
    JR.setField this "LICENSEERRORPAGE" (JV.str "LicensingError.jsp")
    JR.setField this "ERRORPAGE" (JV.str "Error.jsp")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FREEBLISKET_PATH_GLOBALS" "instance" (<- JR.new "FREEBLISKET_PATH_GLOBALS" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "FREEBLISKET_PATH_GLOBALS" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "install")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    JR.setField this "INSTALLPATH" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "views")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    JR.setField this "XSLPATH" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "XSLPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "configuration")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    JR.setField this "CONFIGURATIONPATH" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CONFIGURATIONPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "user")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    JR.setField this "USERCONFIGURATIONPATH" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "CONFIGURATIONPATH")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "context")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])
    JR.setField this "CONTEXTCONFIGURATIONPATH" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    pure this

initialize JR.registerClass {
    name := "FREEBLISKET_PATH_GLOBALS",
    javaName := "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("INSTALLPATH", JV.null), ("XSLPATH", JV.null), ("TEMPLATEPATH", JV.null), ("STYLEPATH", JV.null), ("THEMEPATH", JV.null), ("DBINITPATH", JV.null), ("LINEDATAPATH", JV.null), ("CONFIGURATIONPATH", JV.null), ("USERCONFIGURATIONPATH", JV.null), ("CONTEXTCONFIGURATIONPATH", JV.null), ("LICENSEERRORPAGE", JV.null), ("ERRORPAGE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FREEBLISKET_PATH_GLOBALS


