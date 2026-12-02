-- Generated Code Do Not Modify
-- package org.allbinary.bundle.logic.system.loader
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CryptService

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "abCryptUtil" (<- JR.callStatic "AbCryptUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getDecryptedInputStream_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_inputStream : JV := (JR.arg jargs 2)
    try
        let mut l_key : JV := (<- JR.call (<- JR.callStatic "AbKeys" "getInstance_0" #[]) "getKey_2" #[l_abeClientInformation, l_name])
        let mut l_decrypted : JV := (<- JR.call (<- JR.getField this "abCryptUtil") "decrypt_2" #[l_inputStream, l_key])
        return (<- JR.new "ByteArrayInputStream" #[l_decrypted])
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call this "showLicenseDialog_2" #[l_abeClientInformation, l_e])
            pure ()
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call this "showLicenseDialog_2" #[l_abeClientInformation, l_e])
            pure ()
        else
            throw jex0
    return JV.null


def m_showLicenseDialog_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_e : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT"), l_e])
        let mut l_basicTextJDialog : JV := (<- JR.new "BasicTextJDialog" #[(<- JR.call l_e "getMessage_0" #[])])
        try
            let mut l_abeLicenseInterface : JV := (<- JR.call (<- JR.callStatic "AbeLicenseInterfaceFactory" "getInstance_0" #[]) "getLicenseInstance_1" #[l_abeClientInformation])
            if JR.truth (<- JR.ne l_abeLicenseInterface (<- JR.callStatic "AbeNoLicense" "getInstance_0" #[])) then
                if JR.truth (<- JR.call l_abeLicenseInterface "isValid_0" #[]) then
                    let _ := (<- JR.call l_basicTextJDialog "setText_1" #[(JV.str "Subscription Invalid")])
                    pure ()
                pure ()
            pure ()
        catch jex2 =>
            if (<- JR.isInstanceOfAny jex2 #["LicensingException"]) then
                let mut l_e2 : JV := jex2
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT"), l_e2])
                pure ()
            else
                throw jex2
        let _ := (<- JR.call l_basicTextJDialog "addCloseListener_1" #[(<- JR.new "ExitCloseListener" #[])])
        let _ := (<- JR.call l_basicTextJDialog "setVisible_1" #[(JV.bool true)])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e3 : JV := jex1
            let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getField this "commonStrings") "INIT"), l_e3])
            pure ()
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.callStatic "Globals" "getInstance_0" #[]) "init_2" #[(<- JR.call (<- JR.callInherited this "CryptService" "getClass_0" #[]) "getClassLoader_0" #[]), (JV.str "./")])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Set Globals: ") (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[])), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "CryptService",
    javaName := "org.allbinary.bundle.logic.system.loader.CryptService",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("abCryptUtil", JV.null)],
    statics := #[],
    methods := #[
        ("getDecryptedInputStream_3", #["AbeClientInformationInterface", "String", "InputStream"], false, m_getDecryptedInputStream_3), 
        ("showLicenseDialog_2", #["AbeClientInformationInterface", "Exception"], false, m_showLicenseDialog_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CryptService


