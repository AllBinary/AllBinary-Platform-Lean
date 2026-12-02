-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.os.env
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RuntimeEnvironmentVariables

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTest1_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.java.home")])


def m_getVariable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_var : JV := (JR.arg jargs 0)
    let mut l_environmentVariables : JV := (<- JR.call this "get_0" #[])
    return (<- JR.call l_environmentVariables "getProperty_1" #[l_var])


def m_get_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_process : JV := JV.null
        let mut l_environmentVariables : JV := (<- JR.new "Properties" #[])
        let mut l_operatingSystemInterface : JV := (<- JR.call (<- JR.callStatic "OperatingSystemFactory" "getInstance_0" #[]) "getOperatingSystemInstance_0" #[])
        let mut l_osName : JV := (<- JR.call l_operatingSystemInterface "getName_0" #[])
        let mut l_linuxCommand : JV := (JV.str "env")
        let mut l_windowsCommand : JV := (JV.str "cmd.exe /c set")
        let mut l_solarisCommand : JV := l_linuxCommand
        let mut l_operatingSystems : JV := (<- JR.callStatic "OperatingSystems" "getInstance_0" #[])
        if JR.truth (<- JR.eq (<- JR.call l_osName "compareTo_1" #[(<- JR.getField l_operatingSystems "LINUX")]) (JV.int 0)) then
            l_process := (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "exec_1" #[l_linuxCommand])
            pure ()
        else
            if JR.truth (<- JR.ge (<- JR.call l_osName "indexOf_1" #[(<- JR.getField l_operatingSystems "WINDOWS")]) (JV.int 0)) then
                l_process := (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "exec_1" #[l_windowsCommand])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call l_osName "compareTo_1" #[(<- JR.getField l_operatingSystems "SOLARIS")]) (JV.int 0)) then
                    l_process := (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "exec_1" #[l_solarisCommand])
                    pure ()
                else
                    throw (<- JR.new "Exception" #[])
        let mut l_processInputStreamReader : JV := (<- JR.new "InputStreamReader" #[(<- JR.call l_process "getInputStream_0" #[])])
        let mut l_bufferedReader : JV := (<- JR.new "BufferedReader" #[l_processInputStreamReader])
        let mut l_keyValuePair : JV := JV.null
        repeat
            l_keyValuePair := (<- JR.call l_bufferedReader "readLine_0" #[])
            
            if !(JR.truth (<- JR.ne (l_keyValuePair) JV.null)) then break
            let mut l_index : JV := (JR.asI (<- JR.call l_keyValuePair "indexOf_1" #[(JV.char 61)]))
            let mut l_key : JV := (<- JR.call l_keyValuePair "substring_2" #[(JV.int 0), l_index])
            let mut l_value : JV := (<- JR.call l_keyValuePair "substring_1" #[(<- JR.add l_index (JV.int 1))])
            let _ := (<- JR.call l_environmentVariables "put_2" #[l_key, l_value])
            pure ()
        return l_environmentVariables
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "get()"), l_e])
                pure ()
            return JV.null
        else
            throw jex0
    pure JV.null


def m_getTempDir_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.io.tmpdir")])
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getTempDir()"), l_e])
                pure ()
            return JV.null
        else
            throw jex1
    pure JV.null


def m_getLibraryPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.library.path")])
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getLibraryPath()"), l_e])
                pure ()
            return JV.null
        else
            throw jex2
    pure JV.null


def m_getClassPath_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "java.class.path")])
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getClassPath()"), l_e])
                pure ()
            return JV.null
        else
            throw jex3
    pure JV.null


def m_updateLibraryPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_libPath : JV := (JR.arg jargs 0)
    try
        let mut l_existingPath : JV := (<- JR.call this "getLibraryPath_0" #[])
        let _ := (<- JR.callStatic "System" "setProperty_2" #[(JV.str "java.library.path"), (<- JR.concat (<- JR.concat l_libPath (JV.str ":")) l_existingPath)])
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "updateLibraryPath()"), l_e])
                pure ()
            pure ()
        else
            throw jex4
    pure JV.null


def m_getUserHome_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "user.home")])
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getUserHome()"), l_e])
                pure ()
            return JV.null
        else
            throw jex5
    pure JV.null


def m_getUserDir_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        return (<- JR.callStatic "System" "getProperty_1" #[(JV.str "user.dir")])
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "getUserDir()"), l_e])
                pure ()
            return JV.null
        else
            throw jex6
    pure JV.null


def m_set_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        pure ()
    catch jex7 =>
        if (<- JR.isInstanceOfAny jex7 #["Exception"]) then
            let mut l_e : JV := jex7
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "get()"), l_e])
                pure ()
            pure ()
        else
            throw jex7
    pure JV.null


def m_setVariable_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_var : JV := (JR.arg jargs 0)
    let mut l_val : JV := (JR.arg jargs 1)
    try
        let mut l_process : JV := JV.null
        let mut l_operatingSystemInterface : JV := (<- JR.call (<- JR.callStatic "OperatingSystemFactory" "getInstance_0" #[]) "getOperatingSystemInstance_0" #[])
        let mut l_operatingSystems : JV := (<- JR.callStatic "OperatingSystems" "getInstance_0" #[])
        let mut l_osName : JV := (<- JR.call l_operatingSystemInterface "getName_0" #[])
        let mut l_windowsCommand : JV := (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "cmd.exe /c set") l_var) (JV.str "=")) l_val)
        if JR.truth (<- JR.eq (<- JR.call l_osName "compareTo_1" #[(<- JR.getField l_operatingSystems "LINUX")]) (JV.int 0)) then
            throw (<- JR.new "Exception" #[])
        else
            if JR.truth (<- JR.ge (<- JR.call l_osName "indexOf_1" #[(<- JR.getField l_operatingSystems "WINDOWS")]) (JV.int 0)) then
                l_process := (<- JR.call (<- JR.callStatic "Runtime" "getRuntime_0" #[]) "exec_1" #[l_windowsCommand])
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call l_osName "compareTo_1" #[(<- JR.getField l_operatingSystems "SOLARIS")]) (JV.int 0)) then
                    throw (<- JR.new "Exception" #[])
                else
                    throw (<- JR.new "Exception" #[])
        pure ()
    catch jex8 =>
        if (<- JR.isInstanceOfAny jex8 #["Exception"]) then
            let mut l_e : JV := jex8
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "OSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "setVariable()"), l_e])
                pure ()
            pure ()
        else
            throw jex8
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RuntimeEnvironmentVariables",
    javaName := "org.allbinary.logic.system.os.env.RuntimeEnvironmentVariables",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("getTest1_0", #[], false, m_getTest1_0), 
        ("getVariable_1", #["String"], false, m_getVariable_1), 
        ("get_0", #[], false, m_get_0), 
        ("getTempDir_0", #[], false, m_getTempDir_0), 
        ("getLibraryPath_0", #[], false, m_getLibraryPath_0), 
        ("getClassPath_0", #[], false, m_getClassPath_0), 
        ("updateLibraryPath_1", #["String"], false, m_updateLibraryPath_1), 
        ("getUserHome_0", #[], false, m_getUserHome_0), 
        ("getUserDir_0", #[], false, m_getUserDir_0), 
        ("set_0", #[], false, m_set_0), 
        ("setVariable_2", #["String", "String"], false, m_setVariable_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RuntimeEnvironmentVariables


