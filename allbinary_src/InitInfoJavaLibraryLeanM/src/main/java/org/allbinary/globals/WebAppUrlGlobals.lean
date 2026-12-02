-- Generated Code Do Not Modify
-- package org.allbinary.globals
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WebAppUrlGlobals

def jfields (this : JV) : JM JV := do
    JR.setField this "isWebappPathSet" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isTestingMode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "isTesting_0" #[])


def m_getWebappPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "path")


def m_setWebappPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_path : JV := (JR.arg jargs 0)
    l_path := l_path
    JR.setField this "isWebappPathSet" (JV.bool true)
    pure JV.null


def m_getTestHtmlPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "getTestHtmlPath_0" #[])


def m_getMainPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_mainPath : JV := (<- JR.call (<- JR.callStatic "InitInfo" "getInstance_0" #[]) "getMainPath_0" #[])
    if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_mainPath])) then
        return l_mainPath
    else
        if JR.truth (<- JR.getField this "isWebappPathSet") then
            return (<- JR.call this "getWebappPath_0" #[])
        else
            throw (<- JR.new "Exception" #[(JV.str "Webapp Path is not set")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "UrlGlobalsInterface" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WebAppUrlGlobals",
    javaName := "org.allbinary.globals.WebAppUrlGlobals",
    super := "UrlGlobalsInterface",
    interfaces := #[],
    isInterface := false,
    fields := #[("path", JV.null), ("isWebappPathSet", (JV.bool false))],
    statics := #[],
    methods := #[
        ("isTestingMode_0", #[], false, m_isTestingMode_0), 
        ("getWebappPath_0", #[], false, m_getWebappPath_0), 
        ("setWebappPath_1", #["String"], false, m_setWebappPath_1), 
        ("getTestHtmlPath_0", #[], false, m_getTestHtmlPath_0), 
        ("getMainPath_0", #[], false, m_getMainPath_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WebAppUrlGlobals


