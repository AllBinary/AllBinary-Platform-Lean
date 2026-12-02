-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing.client
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeLicenseClient

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "MINSERVERS" (JR.asI (JV.int 3))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "START"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET")])
        let mut l_xmlRpcAbeLicenseClient : JV := (<- JR.new "XmlRpcAbeLicenseRetrievalClient" #[l_abeClientInformation])
        let mut l_abeLicenseInterface : JV := (<- JR.call l_xmlRpcAbeLicenseClient "get_1" #[JV.null])
        let mut l_licenseId : JV := (<- JR.call l_abeLicenseInterface "getLicenseId_0" #[])
        let mut l_servers : JV := (<- JR.call l_abeLicenseInterface "getServers_0" #[])
        let mut l_isNewLicenseId : JV := (JV.bool false)
        let mut l_isBetterServerList : JV := (JV.bool false)
        let mut l_stringValidationUtil : JV := (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[])
        if JR.truth (<- JR.cand (<- JR.call l_stringValidationUtil "isEmpty_1" #[(<- JR.call l_abeClientInformation "getLicenseId_0" #[])]) (do pure (JR.not (<- JR.call l_abeClientInformation "isSameId_1" #[l_licenseId])))) then
            l_isNewLicenseId := (JV.bool true)
            pure ()
        if JR.truth (<- JR.cand (<- JR.ge (<- JR.call l_servers "size_0" #[]) (<- JR.getField this "MINSERVERS")) (do pure (<- JR.call l_abeClientInformation "isLargerOrDifferentServerList_1" #[l_servers]))) then
            l_isBetterServerList := (JV.bool true)
            pure ()
        if JR.truth (<- JR.cor l_isBetterServerList (do pure l_isNewLicenseId)) then
            let mut l_initInfo : JV := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "read_0" #[])
            let _ := (<- JR.call l_initInfo "setLicenseId_1" #[l_licenseId])
            let _ := (<- JR.call l_initInfo "setServerList_1" #[l_servers])
            let _ := (<- JR.call (<- JR.callStatic "LicenseInitInfoUtil" "getInstance_0" #[]) "write_1" #[l_initInfo])
            let _ := (<- JR.call l_abeClientInformation "init_0" #[])
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getField this "commonStrings") "END"), this, (<- JR.getField (<- JR.getField this "commonStrings") "GET")])
        return l_abeLicenseInterface
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbeLicenseClient",
    javaName := "org.allbinary.logic.system.security.licensing.client.AbeLicenseClient",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("MINSERVERS", (JV.int 0))],
    statics := #[],
    methods := #[
        ("get_1", #["AbeClientInformationInterface"], false, m_get_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeLicenseClient


