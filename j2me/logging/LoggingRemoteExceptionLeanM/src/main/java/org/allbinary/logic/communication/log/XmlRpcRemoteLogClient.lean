-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlRpcRemoteLogClient

def jfields (this : JV) : JM JV := do
    JR.setField this "noCrypt" (<- JR.new "NoCrypt" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    try
        let mut l_param : JV := (<- JR.new "BasicArrayListD" #[])
        let mut l_serverUrl : JV := (<- JR.call (<- JR.callInherited this "XmlRpcRemoteLogClient" "getClientInfo_0" #[]) "getLicenseServer_1" #[(<- JR.callInherited this "XmlRpcRemoteLogClient" "getServer_0" #[])])
        let mut l_index : JV := (JR.asI (<- JR.call l_serverUrl "lastIndexOf_1" #[(JV.str "/")]))
        l_serverUrl := (<- JR.concat (<- JR.call l_serverUrl "substring_2" #[(JV.int 0), (<- JR.add l_index (JV.int 1))]) (JV.str "logservssl.php"))
        let mut l_xmlRpcClient : JV := (<- JR.new "XmlRpcClient" #[l_serverUrl])
        let _ := (<- JR.callInherited this "XmlRpcRemoteLogClient" "setClient_1" #[l_xmlRpcClient])
        let _ := (<- JR.call l_xmlRpcClient "setBasicAuthentication_2" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
        let mut l_hashtable : JV := l_anyType
        let _ := (<- JR.call l_param "add_1" #[l_hashtable])
        let mut l_result : JV := (<- JR.call l_xmlRpcClient "executeWithCrypt_3" #[(<- JR.callInherited this "XmlRpcRemoteLogClient" "getRemoteMethod_0" #[]), l_param, (<- JR.getField this "noCrypt")])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "RESULT_") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE")) (<- JR.call l_result "toString_0" #[]))])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["IOException"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(JV.str "IOException Trying Other Servers")])
            if JR.truth (JR.not (<- JR.call (<- JR.call l_e "getMessage_0" #[]) "startsWith_1" #[(<- JR.getInherited this "XmlRpcRemoteLogClient" "HOST_NOT_RESOLVED")])) then
                return (<- JR.callInherited this "XmlRpcRemoteLogClient" "tryAnother_1" #[l_anyType])
            else
                throw (<- JR.new "Exception" #[(<- JR.getInherited this "XmlRpcRemoteLogClient" "HOST_NOT_RESOLVED_MSG")])
            pure ()
        else if (<- JR.isInstanceOfAny jex0 #["XmlRpcException"]) then
            let mut l_e : JV := jex0
            return (<- JR.callInherited this "XmlRpcRemoteLogClient" "tryAnother_1" #[l_anyType])
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            return (<- JR.callInherited this "XmlRpcRemoteLogClient" "tryAnother_1" #[l_anyType])
        else
            throw jex0
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clientInfo : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "XmlRpcAbeClient" this #[l_clientInfo, (JV.str "SSLLogServ.logUtil")]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "XmlRpcRemoteLogClient",
    javaName := "org.allbinary.logic.communication.log.XmlRpcRemoteLogClient",
    super := "XmlRpcAbeClient",
    interfaces := #[],
    isInterface := false,
    fields := #[("noCrypt", JV.null)],
    statics := #[],
    methods := #[
        ("get_1", #["Any"], false, m_get_1), 
        ("jinit_1", #["AbeClientInformationInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlRpcRemoteLogClient


