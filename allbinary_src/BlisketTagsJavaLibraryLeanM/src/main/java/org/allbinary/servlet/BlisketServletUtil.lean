-- Generated Code Do Not Modify
-- package org.allbinary.servlet
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BlisketServletUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BlisketServletUtil" "instance" (<- JR.new "BlisketServletUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BlisketServletUtil" "instance")


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_urlGlobals : JV := (<- JR.new "AppUrlGlobals" #[])
    let _ := (<- JR.call l_urlGlobals "setWebappPath_1" #[(<- JR.call (<- JR.call l_request "getServletContext_0" #[]) "getRealPath_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR")])])
    let _ := (<- JR.callStatic "URLGLOBALS" "init_1" #[l_urlGlobals])
    let _ := (<- JR.callStatic "WebappClassLoaderInfo" "setLoader_1" #[(<- JR.call (<- JR.callInherited this "BlisketServletUtil" "getClass_0" #[]) "getClassLoader_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BlisketServletUtil",
    javaName := "org.allbinary.servlet.BlisketServletUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_1", #["HttpServletRequest"], false, m_init_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BlisketServletUtil


