-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PrintLicenseInitInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getLicenseInitInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_licenseInitInfoUtil : JV := (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[])
    if JR.truth (<- JR.call (<- JR.callStatic "FileFactory" "getInstance_0" #[]) "isFile_1" #[(<- JR.call l_licenseInitInfoUtil "getFilePath_0" #[])]) then
        return (<- JR.call l_licenseInitInfoUtil "read_0" #[])
    else
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "No Licence File at: ") (<- JR.call l_licenseInitInfoUtil "getFilePath_0" #[]))])
        return (<- JR.new "LicenseInitInfo" #[])
    pure JV.null


def m_printInitInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_licenseInitInfo : JV := (<- JR.call this "getLicenseInitInfo_0" #[])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "License ID: ") (<- JR.call l_licenseInitInfo "getLicenseId_0" #[]))])
        let mut l_list : JV := (<- JR.call l_licenseInitInfo "getServerList_0" #[])
        let mut l_size : JV := (JR.asI (<- JR.call l_list "size_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "Lic Serv: ") (<- JR.call l_list "get_1" #[l_index]))])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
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
    let mut l_initInfo : JV := (<- JR.new "PrintLicenseInitInfo" #[l_args])
    let _ := (<- JR.call l_initInfo "printInitInfo_0" #[])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_options : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "setFilePath_1" #[(<- JR.concat (<- JR.getStatic "PrintLicenseInitInfo" "PATH") (<- JR.getField (<- JR.callStatic "PATH_GLOBALS" "getInstance_0" #[]) "INIT_PATH"))])
    pure this

initialize JR.registerClass {
    name := "PrintLicenseInitInfo",
    javaName := "org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("PATH", (JV.str "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"))],
    methods := #[
        ("getLicenseInitInfo_0", #[], false, m_getLicenseInitInfo_0), 
        ("printInitInfo_0", #[], false, m_printInitInfo_0), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_1", #["StringArr"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PrintLicenseInitInfo


