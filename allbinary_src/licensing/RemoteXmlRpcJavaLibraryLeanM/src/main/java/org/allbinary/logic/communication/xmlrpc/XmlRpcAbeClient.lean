-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.xmlrpc
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_XmlRpcAbeClient

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "client" (<- JR.getStatic "NullXmlRpcHandler" "NULL_XML_RPC_HANDLER")
    JR.setField this "START_SERVER" (JV.str "Start With Server #")
    JR.setField this "TRYING" (JV.str "Trying Server #")
    JR.setField this "SEP" (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "COLON_SEP")
    JR.setField this "CLIENT_INFO" (JV.str "Client Info: \n")
    JR.setField this "RESULT" (<- JR.concat (<- JR.getField (<- JR.callStatic "CommonLabels" "getInstance_0" #[]) "RESULT_") (<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "NEW_LINE"))
    JR.setField this "INVALID" (JV.str "License data is Invalid Trying Other Servers")
    JR.setField this "EXCEPTION_IN_CLIENT" (JV.str "Exception in client")
    JR.setField this "SERVER_REPORTED_ERROR" (JV.str "Server reported error")
    JR.setField this "UNKNOWN_ERROR" (JV.str "Unknown License Retrieval Failure")
    JR.setField this "TRYING_OTHER_SERVERS" (JV.str "IOException Trying Other Servers")
    JR.setField this "HOST_NOT_RESOLVED_MSG" (JV.str "Not Trying Again Since Host Unresolved")
    JR.setField this "HOST_NOT_RESOLVED" (JV.str "Host is unresolved")
    JR.setField this "myRandomFactory" (<- JR.callStatic "MyRandomFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.getField this "commonStrings") "NOT_IMPLEMENTED"), this])
    return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")


def m_tryAnother_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_anyType : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.lt (<- JR.call this "getServer_0" #[]) (<- JR.call this "getMaxServers_0" #[])) then
        let _ := (<- JR.call this "setServer_1" #[(<- JR.add (<- JR.call this "getServer_0" #[]) (JV.int 1))])
        pure ()
    else
        let _ := (<- JR.call this "setServer_1" #[(JV.int 0)])
        pure ()
    if JR.truth (<- JR.cand (<- JR.ne (<- JR.call this "getServer_0" #[]) (<- JR.call this "getStart_0" #[])) (do pure (JR.not (<- JR.call this "isIsDone_0" #[])))) then
        return (<- JR.call this "get_1" #[l_anyType])
    else
        let _ := (<- JR.call this "setIsDone_1" #[(JV.bool true)])
        pure ()
    throw (<- JR.new "Exception" #[(JV.str "Tried All Servers But Still Failed")])


def m_getClientInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "clientInfo")


def m_getClient_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "client")


def m_setClient_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_client : JV := (JR.arg jargs 0)
    JR.setField this "client" l_client
    pure JV.null


def m_getServer_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "server"))


def m_setServer_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_server : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "server" (JR.asI l_server)
    pure JV.null


def m_getStart_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "start"))


def m_setStart_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_start : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "start" (JR.asI l_start)
    pure JV.null


def m_getMaxServers_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "maxServers"))


def m_setMaxServers_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxServers : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "maxServers" (JR.asI l_maxServers)
    pure JV.null


def m_isIsDone_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "isDone")


def m_setIsDone_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_isDone : JV := (JR.arg jargs 0)
    JR.setField this "isDone" l_isDone
    pure JV.null


def m_getRemoteMethod_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "remoteMethod")


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_clientInfo : JV := (JR.arg jargs 0)
    let mut l_remoteMethod : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "remoteMethod" l_remoteMethod
    JR.setField this "clientInfo" l_clientInfo
    if JR.truth (<- JR.gt (<- JR.call l_clientInfo "getNumberOfLicenseServers_0" #[]) (JV.int 1)) then
        JR.setField this "maxServers" (JR.asI (<- JR.sub (<- JR.call l_clientInfo "getNumberOfLicenseServers_0" #[]) (JV.int 2)))
        JR.setField this "start" (JR.asI (<- JR.add (<- JR.call (<- JR.getField this "myRandomFactory") "getAbsoluteNextInt_1" #[(<- JR.getField this "maxServers")]) (JV.int 1)))
        pure ()
    else
        if JR.truth (<- JR.eq (<- JR.call l_clientInfo "getNumberOfLicenseServers_0" #[]) (JV.int 1)) then
            JR.setField this "maxServers" (JR.asI (JV.int 0))
            JR.setField this "start" (JR.asI (JV.int 0))
            pure ()
    JR.setField this "isDone" (JV.bool false)
    JR.setField this "server" (JR.asI (<- JR.getField this "start"))
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "START_SERVER")])
    let _ := (<- JR.call l_stringBuffer "appendint_1" #[(<- JR.call this "getServer_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "SEP")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_clientInfo "getLicenseServer_1" #[(<- JR.call this "getServer_0" #[])])])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "XmlRpcAbeClient",
    javaName := "org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("remoteMethod", JV.null), ("clientInfo", JV.null), ("client", JV.null), ("server", (JV.int 0)), ("start", (JV.int 0)), ("maxServers", (JV.int 0)), ("isDone", (JV.bool false)), ("START_SERVER", JV.null), ("TRYING", JV.null), ("SEP", JV.null), ("CLIENT_INFO", JV.null), ("RESULT", JV.null), ("INVALID", JV.null), ("EXCEPTION_IN_CLIENT", JV.null), ("SERVER_REPORTED_ERROR", JV.null), ("UNKNOWN_ERROR", JV.null), ("TRYING_OTHER_SERVERS", JV.null), ("HOST_NOT_RESOLVED_MSG", JV.null), ("HOST_NOT_RESOLVED", JV.null), ("myRandomFactory", JV.null)],
    statics := #[("isOnline", (JV.bool true))],
    methods := #[
        ("get_1", #["Any"], false, m_get_1), 
        ("tryAnother_1", #["Any"], false, m_tryAnother_1), 
        ("getClientInfo_0", #[], false, m_getClientInfo_0), 
        ("getClient_0", #[], false, m_getClient_0), 
        ("setClient_1", #["XmlRpcClient"], false, m_setClient_1), 
        ("getServer_0", #[], false, m_getServer_0), 
        ("setServer_1", #["int"], false, m_setServer_1), 
        ("getStart_0", #[], false, m_getStart_0), 
        ("setStart_1", #["int"], false, m_setStart_1), 
        ("getMaxServers_0", #[], false, m_getMaxServers_0), 
        ("setMaxServers_1", #["int"], false, m_setMaxServers_1), 
        ("isIsDone_0", #[], false, m_isIsDone_0), 
        ("setIsDone_1", #["boolean"], false, m_setIsDone_1), 
        ("getRemoteMethod_0", #[], false, m_getRemoteMethod_0), 
        ("jinit_2", #["AbeClientInformationInterface", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_XmlRpcAbeClient


