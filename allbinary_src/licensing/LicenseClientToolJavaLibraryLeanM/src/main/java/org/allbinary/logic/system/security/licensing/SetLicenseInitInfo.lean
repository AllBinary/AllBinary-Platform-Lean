-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SetLicenseInitInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "vector" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "SetLicenseInitInfo" "stdinput" (<- JR.new "BufferedReader" #[(<- JR.new "InputStreamReader" #[(<- JR.getStatic "System" "in")])])
    pure JV.null


def m_getLicenseInitInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_licenseInitInfoUtil : JV := (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "isFile_1" #[(<- JR.getField l_licenseInitInfoUtil "INITFILENAME")]) then
        return (<- JR.call l_licenseInitInfoUtil "read_0" #[])
    else
        return (<- JR.new "LicenseInitInfo" #[])
    pure JV.null


def m_createNewLicenseInitInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_licenceServerVector : JV := (JR.arg jargs 0)
    try
        if JR.truth (<- JR.eq l_licenceServerVector JV.null) then
            throw (<- JR.new "Exception" #[(JV.str "null BasicArrayList Passed - Just Make Empty if you want")])
        let mut l_licenseInitInfo : JV := (<- JR.call this "getLicenseInitInfo_0" #[])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")])
        let _ := (<- JR.call l_licenseInitInfo "clearServers_0" #[])
        let mut l_file : JV := (<- JR.new "File" #[(<- JR.concat (<- JR.getStatic "PrintLicenseInitInfo" "PATH") (JV.str "licenseservers.txt"))])
        let mut l_reader : JV := (<- JR.new "FileReader" #[l_file])
        let mut l_lineNumberReader : JV := (<- JR.new "LineNumberReader" #[l_reader])
        repeat
            if !(JR.truth (<- JR.call l_lineNumberReader "ready_0" #[])) then break
            let _ := (<- JR.call l_licenseInitInfo "addServer_1" #[(<- JR.call l_lineNumberReader "readLine_0" #[])])
            pure ()
        let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "write_1" #[l_licenseInitInfo])
        let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "read_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "print_1" #[(<- JR.concat (JV.str "Error: ") l_e)])
            let _ := (<- JR.call l_e "printStackTrace_0" #[])
            pure ()
        else
            throw jex0
    pure JV.null


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    let mut l_initInfo : JV := (<- JR.new "SetLicenseInitInfo" #[l_args])
    let _ := (<- JR.call l_initInfo "createNewLicenseInitInfo_1" #[(<- JR.new "BasicArrayListD" #[])])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_options : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "setFilePath_1" #[(<- JR.concat (<- JR.getStatic "PrintLicenseInitInfo" "PATH") (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH"))])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 1))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_options))) then break
            let _ := (<- JR.call (<- JR.getField this "vector") "add_1" #[(<- JR.aget l_options l_index)])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "SetLicenseInitInfo",
    javaName := "org.allbinary.logic.system.security.licensing.SetLicenseInitInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("vector", JV.null)],
    statics := #[("stdinput", JV.null)],
    methods := #[
        ("getLicenseInitInfo_0", #[], false, m_getLicenseInitInfo_0), 
        ("createNewLicenseInitInfo_1", #["BasicArrayList"], false, m_createNewLicenseInitInfo_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_1", #["StringArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SetLicenseInitInfo


