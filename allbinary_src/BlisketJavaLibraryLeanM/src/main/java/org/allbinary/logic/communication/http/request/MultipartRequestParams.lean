-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MultipartRequestParams

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_MultipartRequestParams" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "special" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setSpecial_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "special" (JV.bool true)
    pure JV.null


def m_processMultipartRequest_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    try
        let mut l_specialRequest : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_multipartRequestList : JV := (<- JR.call (<- JR.callStatic "AbFileUploadFactory" "getInstance_0" #[]) "getFileItemStreamList_1" #[l_request])
        if JR.truth (<- JR.ne l_multipartRequestList JV.null) then
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_MultipartRequestParams") "putF_3" #[(<- JR.concat (JV.str "FileItem List Size: ") (<- JR.call l_multipartRequestList "size_0" #[])), this, (JV.str "processMultipartRequest()")])
                pure ()
            let mut l_fileItemArray : JV := (<- JR.call l_multipartRequestList "toArray_0" #[])
            let mut l_size : JV := (JR.asI (<- JR.alen l_fileItemArray))
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    let mut l_fileItem : JV := (<- JR.aget l_fileItemArray l_index)
                    let mut l_name : JV := (<- JR.call l_fileItem "getName_0" #[])
                    if JR.truth (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isEmpty_1" #[l_name]) then
                        let _ := (<- JR.call l_specialRequest "put_2" #[(<- JR.call l_fileItem "getFieldName_0" #[]), (<- JR.call l_fileItem "getString_0" #[])])
                        pure ()
                    else
                        let _ := (<- JR.call l_specialRequest "put_2" #[(<- JR.call l_fileItem "getFieldName_0" #[]), l_fileItem])
                        pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_MultipartRequestParams") "putF_3" #[(<- JR.concat (JV.str "Special Request Data: ") (<- JR.call l_specialRequest "toString_0" #[])), this, (JV.str "processMultipartRequest()")])
                pure ()
            let _ := (<- JR.call this "setSpecial_0" #[])
            let _ := (<- JR.callInherited this "MultipartRequestParams" "setMap_1" #[l_specialRequest])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["FileUploadBase_InvalidContentTypeException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_MultipartRequestParams") "putF_3" #[(JV.str "Using Normal RequestParams"), this, (JV.str "processMultipartRequest()")])
                pure ()
            let _ := (<- JR.callSuper "RequestParams" this "setMap_1" #[(<- JR.call l_request "getParameterMap_0" #[])])
            pure ()
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUESTERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_MultipartRequestParams") "putF_3" #[(JV.str "Should Not Occur"), this, (JV.str "processMultipartRequest()")])
                pure ()
            let _ := (<- JR.callSuper "RequestParams" this "setMap_1" #[(<- JR.call l_request "getParameterMap_0" #[])])
            pure ()
        else
            throw jex0
    pure JV.null


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "special") then
        return (<- JR.callInherited this "MultipartRequestParams" "getMap_0" #[])
    else
        return (<- JR.callSuper "RequestParams" this "toHashMap_0" #[])
    pure JV.null


def jinit_1_HttpServletRequest (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RequestParams" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "processMultipartRequest_1" #[l_request])
    pure this


def jinit_1_PageContext (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "RequestParams" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "processMultipartRequest_1" #[(<- JR.call l_pageContext "getRequest_0" #[])])
    pure this

initialize JR.registerClass {
    name := "MultipartRequestParams",
    javaName := "org.allbinary.logic.communication.http.request.MultipartRequestParams",
    super := "RequestParams",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_MultipartRequestParams", JV.null), ("special", (JV.bool false))],
    statics := #[],
    methods := #[
        ("setSpecial_0", #[], false, m_setSpecial_0), 
        ("processMultipartRequest_1", #["HttpServletRequest"], false, m_processMultipartRequest_1), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("jinit_1", #["HttpServletRequest"], false, jinit_1_HttpServletRequest), 
        ("jinit_1", #["PageContext"], false, jinit_1_PageContext)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MultipartRequestParams


