-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeHttpRequestInfoData

def jfields (this : JV) : JM JV := do
    JR.setField this "HTTP_USER_AGENT" (JV.str "HTTP_USER_AGENT")
    JR.setField this "REMOTE_ADDRESS" (JV.str "REMOTE_ADDRESS")
    JR.setField this "REMOTE_HOST" (JV.str "REMOTE_HOST")
    JR.setField this "REMOTE_HOST_BY_ADDRESS" (JV.str "REMOTE_HOST_BY_ADDRESS")
    JR.setField this "REMOTE_PORT" (JV.str "REMOTE_PORT")
    JR.setField this "REQUEST_FILE_PATH" (JV.str "REQUEST_FILE_PATH")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "AbeHttpRequestInfoData" "instance" (<- JR.new "AbeHttpRequestInfoData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "AbeHttpRequestInfoData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbeHttpRequestInfoData",
    javaName := "org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("HTTP_USER_AGENT", JV.null), ("REMOTE_ADDRESS", JV.null), ("REMOTE_HOST", JV.null), ("REMOTE_HOST_BY_ADDRESS", JV.null), ("REMOTE_PORT", JV.null), ("REQUEST_FILE_PATH", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeHttpRequestInfoData


