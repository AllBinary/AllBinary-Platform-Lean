-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.licensing.client
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlRpcAbeLicenseRetrievalClient

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_XmlRpcAbeLicenseRetrievalClient" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let mut l_cryptInterface : JV := (JR.arg jargs 1)
    try
        let mut l_server : JV := (<- JR.call (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "getClientInfo_0" #[]) "getLicenseServer_1" #[(<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "getServer_0" #[])])
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "TRYING")])
        let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "getServer_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "SEP")])
        let _ := (<- JR.call l_stringBuffer "append_1" #[l_server])
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "START_LABEL") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET")])
        let mut l_param : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_xmlRpcClient : JV := (<- JR.new "XmlRpcClient" #[l_server])
        let _ := (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "setClient_1" #[l_xmlRpcClient])
        let _ := (<- JR.call l_xmlRpcClient "setBasicAuthentication_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_hashtable : JV := (<- JR.call (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "getClientInfo_0" #[]) "toHashtable_0" #[])
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "putF_3" #[(<- JR.concat (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "CLIENT_INFO") (<- JR.call l_hashtable "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET")])
        let _ := (<- JR.call l_param "add_1" #[l_hashtable])
        let mut l_result : JV := (<- JR.call l_xmlRpcClient "executeWithCrypt_3" #[(<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "getRemoteMethod_0" #[]), l_param, l_cryptInterface])
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "putF_3" #[(<- JR.concat (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "RESULT") (<- JR.call l_result "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET")])
        let mut l_resultHashtable : JV := l_result
        if JR.truth (JR.not (<- JR.callStatic "AbeClientLicense" "hasRequiredKeys_1" #[l_resultHashtable])) then
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "putF_3" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "INVALID"), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET")])
            return (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "tryAnother_1" #[l_anyType])
        let mut l_abeLicenseInterface : JV := (<- JR.new "AbeClientLicense" #[l_resultHashtable])
        let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "putF_3" #[(<- JR.concat (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "END") (<- JR.call l_stringBuffer "toString_0" #[])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET")])
        JR.setInherited this "XmlRpcAbeLicenseRetrievalClient" "isOnline" (JV.bool true)
        return l_abeLicenseInterface
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IOException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "put_4" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "EXCEPTION_IN_CLIENT"), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET"), l_e])
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "putF_3" #[(<- JR.concat (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "TRYING_OTHER_SERVERS") (<- JR.call (<- JR.callStatic "ExceptionUtil" "getInstance_0" #[]) "getStackTrace_1" #[l_e])), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET")])
            if JR.truth (JR.not (<- JR.call (<- JR.call l_e "getMessage_0" #[]) "startsWith_1" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "HOST_NOT_RESOLVED")])) then
                return (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "tryAnother_1" #[l_anyType])
            else
                JR.setInherited this "XmlRpcAbeLicenseRetrievalClient" "isOnline" (JV.bool false)
                throw (<- JR.new "Exception" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "HOST_NOT_RESOLVED_MSG")])
            pure ()
        else if (<- JR.isInstanceOfAny jex0 #["XmlRpcException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "put_4" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "SERVER_REPORTED_ERROR"), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET"), l_e])
            return (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "tryAnother_1" #[l_anyType])
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getField this "logUtil_XmlRpcAbeLicenseRetrievalClient") "put_4" #[(<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "UNKNOWN_ERROR"), this, (<- JR.getField (<- JR.getInherited this "XmlRpcAbeLicenseRetrievalClient" "commonStrings") "GET"), l_e])
            return (<- JR.callInherited this "XmlRpcAbeLicenseRetrievalClient" "tryAnother_1" #[l_anyType])
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clientInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "XmlRpcAbeClient" this #[l_clientInfo, (JV.str "LicServ.getLicense")]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "XmlRpcAbeLicenseRetrievalClient",
    javaName := "org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient",
    super := "XmlRpcAbeClient",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_XmlRpcAbeLicenseRetrievalClient", JV.null)],
    statics := #[],
    methods := #[
        ("get_2", #["Any", "CryptInterface"], false, m_get_2), 
        ("jinit_1", #["AbeClientInformationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlRpcAbeLicenseRetrievalClient


