-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbeHttpRequestInfo

def jfields (this : JV) : JM JV := do
    JR.setField this "NAME" (JV.str "AbeHttpRequestInfo")
    JR.setField this "abeHttpRequestInfoData" (<- JR.callStatic "AbeHttpRequestInfoData" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "HTTP_USER_AGENT"), (<- JR.getField this "httpUserAgent")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_ADDRESS"), (<- JR.getField this "remoteAddress")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_HOST"), (<- JR.getField this "remoteHost")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_HOST_BY_ADDRESS"), (<- JR.getField this "remoteHostByAddr")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_PORT"), (<- JR.getField this "remotePort")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REQUEST_FILE_PATH"), (<- JR.getField this "requestedFilePath")])
    return l_hashMap


def m_toVector_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_vector : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "httpUserAgent")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "remoteAddress")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "remoteHost")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "remoteHostByAddr")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "remotePort")])
    let _ := (<- JR.call l_vector "add_1" #[(<- JR.getField this "requestedFilePath")])
    return l_vector


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.getField this "NAME")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "HTTP_USER_AGENT")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField this "httpUserAgent")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]) "append_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_ADDRESS")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField this "remoteAddress")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]) "append_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_HOST")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField this "remoteHost")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]) "append_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_HOST_BY_ADDRESS")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField this "remoteHostByAddr")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]) "append_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_PORT")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField this "remotePort")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")]) "append_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REQUEST_FILE_PATH")]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "COLON_SEP")]) "append_1" #[(<- JR.getField this "requestedFilePath")]) "toString_0" #[])


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "httpUserAgent" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "HTTP_USER_AGENT")])])
    JR.setField this "remoteAddress" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_ADDRESS")])])
    JR.setField this "remoteHost" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_HOST")])])
    JR.setField this "remoteHostByAddr" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_HOST_BY_ADDRESS")])])
    JR.setField this "remotePort" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REMOTE_PORT")])])
    JR.setField this "requestedFilePath" (<- JR.call l_stringUtil "getNonNull_1" #[(<- JR.call l_hashMap "get_1" #[(<- JR.getField (<- JR.getField this "abeHttpRequestInfoData") "REQUEST_FILE_PATH")])])
    pure this


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_httpServletRequest : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "httpUserAgent" (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_enumuration : JV := (<- JR.call l_httpServletRequest "getHeaderNames_0" #[])
    repeat
        if !(JR.truth (<- JR.call l_enumuration "hasMoreElements_0" #[])) then break
        let mut l_key : JV := (<- JR.call l_enumuration "nextElement_0" #[])
        let mut l_value : JV := (<- JR.call l_httpServletRequest "getHeader_1" #[l_key])
        if JR.truth (<- JR.ge (<- JR.call l_key "indexOf_1" #[(JV.str "user")]) (JV.int 0)) then
            JR.setField this "httpUserAgent" (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "key: ") l_key) (JV.str " value: ")) l_value)
            pure ()
        pure ()
    JR.setField this "remoteHostByAddr" (<- JR.getField l_stringUtil "EMPTY_STRING")
    JR.setField this "remoteAddress" (<- JR.call l_httpServletRequest "getRemoteAddr_0" #[])
    JR.setField this "remoteHost" (<- JR.call l_httpServletRequest "getRemoteHost_0" #[])
    JR.setField this "requestedFilePath" (<- JR.call l_httpServletRequest "getServletPath_0" #[])
    JR.setField this "remotePort" (<- JR.callStatic "Integer" "toString_1" #[(<- JR.call l_httpServletRequest "getRemotePort_0" #[])])
    pure this

initialize JR.registerClass {
    name := "AbeHttpRequestInfo",
    javaName := "org.allbinary.logic.communication.http.request.AbeHttpRequestInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NAME", JV.null), ("abeHttpRequestInfoData", JV.null), ("commonSeps", JV.null), ("httpUserAgent", JV.null), ("remoteAddress", JV.null), ("remoteHost", JV.null), ("remoteHostByAddr", JV.null), ("remotePort", JV.null), ("requestedFilePath", JV.null)],
    statics := #[],
    methods := #[
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("toVector_0", #[], false, m_toVector_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbeHttpRequestInfo


