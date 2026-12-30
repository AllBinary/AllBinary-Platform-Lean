-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SystemProperties

def jfields (this : JV) : JM JV := do
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "OS_NAME" (JV.str "os.name")
    JR.setField this "OS_ARCH" (JV.str "os.arch")
    JR.setField this "OS_VERSION" (JV.str "os.version")
    JR.setField this "USER_HOME" (JV.str "user.home")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SystemProperties" "instance" (<- JR.new "SystemProperties" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "SystemProperties" "instance")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "System" "getProperty_1" #[(<- JR.getField this "OS_NAME")])


def m_getArch_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "System" "getProperty_1" #[(<- JR.getField this "OS_ARCH")])


def m_getVersion_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "System" "getProperty_1" #[(<- JR.getField this "OS_VERSION")])


def m_getUserHomePath_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "System" "getProperty_1" #[(<- JR.getField this "USER_HOME")])


def m_getJavaHome_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.java.home")])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getJavaHome()"), l_e])
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        else
            throw jex0
    pure JV.null


def m_getTempDir_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.io.tmpdir")])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getTempDir()"), l_e])
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        else
            throw jex1
    pure JV.null


def m_getLibraryPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.library.path")])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getLibraryPath()"), l_e])
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        else
            throw jex2
    pure JV.null


def m_getClassPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.class.path")])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getClassPath()"), l_e])
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        else
            throw jex3
    pure JV.null


def m_getUserHome_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "user.home")])
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getUserHome()"), l_e])
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        else
            throw jex4
    pure JV.null


def m_getUserDir_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "user.dir")])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getUserDir()"), l_e])
            return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        else
            throw jex5
    pure JV.null


def m_printUsage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(JV.str "Usage: java -cp ")]) "append_1" #[(<- JR.call this "getClassPath_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "SPACE")]) "append_1" #[(<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getName_0" #[])]) "toString_0" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SystemProperties",
    javaName := "org.allbinary.logic.system.os.SystemProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonStrings", JV.null), ("OS_NAME", JV.null), ("OS_ARCH", JV.null), ("OS_VERSION", JV.null), ("USER_HOME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("getArch_0", #[], false, m_getArch_0), 
        ("getVersion_0", #[], false, m_getVersion_0), 
        ("getUserHomePath_0", #[], false, m_getUserHomePath_0), 
        ("getJavaHome_0", #[], false, m_getJavaHome_0), 
        ("getTempDir_0", #[], false, m_getTempDir_0), 
        ("getLibraryPath_0", #[], false, m_getLibraryPath_0), 
        ("getClassPath_0", #[], false, m_getClassPath_0), 
        ("getUserHome_0", #[], false, m_getUserHome_0), 
        ("getUserDir_0", #[], false, m_getUserDir_0), 
        ("printUsage_1", #["Any"], false, m_printUsage_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SystemProperties


