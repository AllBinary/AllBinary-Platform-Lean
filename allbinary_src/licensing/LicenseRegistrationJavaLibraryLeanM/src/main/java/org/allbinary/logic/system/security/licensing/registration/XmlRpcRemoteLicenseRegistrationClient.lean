-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing.registration
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlRpcRemoteLicenseRegistrationClient

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_XmlRpcRemoteLicenseRegistrationClient" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "PAGE" (JV.str "licenseregistrationserverssl.php")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_cryptInterface : JV := (JR.arg jargs 1)
    try
        let mut l_server : JV := (<- JR.call (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "getClientInfo_0" #[]) "getLicenseServer_1" #[(<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "getServer_0" #[])])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "TRYING")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "getServer_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "SEP")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_server])
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcRemoteLicenseRegistrationClient") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START_LABEL") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "commonStrings") "GET")])
        let mut l_param : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_serverUrl : JV := (<- JR.call (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "getClientInfo_0" #[]) "getLicenseServer_1" #[(<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "getServer_0" #[])])
        let mut l_index : JV := (JR.asI (<- JR.call l_serverUrl "lastIndexOf_1" #[(JV.str "/")]))
        l_serverUrl := (<- JR.concat (<- JR.call l_serverUrl "substring_2" #[(JV.int 0), (<- JR.add l_index (JV.int 1))]) (<- JR.getField this "PAGE"))
        let mut l_xmlRpcClient : JV := (<- JR.new "XmlRpcClient" #[l_serverUrl])
        let _ := (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "setClient_1" #[l_xmlRpcClient])
        let _ := (<- JR.call l_xmlRpcClient "setBasicAuthentication_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_hashtable : JV := l_anyType
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcRemoteLicenseRegistrationClient") "putF_3" #[(<- JR.concat (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "CLIENT_INFO") (<- JR.call l_hashtable "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "commonStrings") "GET")])
        let _ := (<- JR.call l_param "add_1" #[l_hashtable])
        let mut l_result : JV := (<- JR.call l_xmlRpcClient "executeWithCrypt_3" #[(<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "getRemoteMethod_0" #[]), l_param, l_cryptInterface])
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcRemoteLicenseRegistrationClient") "putF_3" #[(<- JR.concat (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "RESULT") (<- JR.call l_result "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "commonStrings") "GET")])
        JR.setInherited this "XmlRpcRemoteLicenseRegistrationClient" "isOnline" (JV.bool true)
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IOException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcRemoteLicenseRegistrationClient") "putF_3" #[(<- JR.concat (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "TRYING_OTHER_SERVERS") (<- JR.call (<- JR.callStatic "ExceptionUtil" "getInstance_0" #[]) "getStackTrace_1" #[l_e])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "commonStrings") "GET")])
            if JR.truth (JR.not (<- JR.call (<- JR.call l_e "getMessage_0" #[]) "startsWith_1" #[(<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "HOST_NOT_RESOLVED")])) then
                return (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "tryAnother_1" #[l_anyType])
            else
                throw (<- JR.new "Exception" #[(<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "HOST_NOT_RESOLVED_MSG")])
            pure ()
        else if (<- JR.isInstanceOfAny jex0 #["XmlRpcException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcRemoteLicenseRegistrationClient") "put_4" #[(<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "SERVER_REPORTED_ERROR"), this, (<- JR.getField (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "commonStrings") "GET"), l_e])
            return (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "tryAnother_1" #[l_anyType])
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcRemoteLicenseRegistrationClient") "put_4" #[(<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "UNKNOWN_ERROR"), this, (<- JR.getField (<- JR.getInherited this "XmlRpcRemoteLicenseRegistrationClient" "commonStrings") "GET"), l_e])
            return (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "tryAnother_1" #[l_anyType])
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clientInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "XmlRpcAbeClient" this #[l_clientInfo, (JV.str "LicenseRegistrationServer.process")]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "XmlRpcRemoteLicenseRegistrationClient" "setServer_1" #[(JV.int 0)])
    pure this

initialize JR.registerClass {
    name := "XmlRpcRemoteLicenseRegistrationClient",
    javaName := "org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient",
    super := "XmlRpcAbeClient",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_XmlRpcRemoteLicenseRegistrationClient", JV.null), ("PAGE", JV.null)],
    statics := #[],
    methods := #[
        ("get_2", #["Any", "CryptInterface"], false, m_get_2), 
        ("jinit_1", #["AbeClientInformationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlRpcRemoteLicenseRegistrationClient


