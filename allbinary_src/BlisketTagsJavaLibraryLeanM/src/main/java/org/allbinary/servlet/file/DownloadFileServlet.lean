-- Generated Code Do Not Modify
-- package org.allbinary.servlet.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DownloadFileServlet

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "DOWNLOAD" (JV.str "download")
    JR.setField this "DEFAULT_BUFFER_SIZE" (JR.asI (JV.int 16384))
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processRequest_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    let mut l_inputStream : JV := JV.null
    try
        let _ := (<- JR.call (<- JR.callStatic "BlisketServletUtil" "getInstance_0" #[]) "init_1" #[l_request])
        let mut l_requestPath : JV := (<- JR.call l_request "getRequestURI_0" #[])
        if JR.truth (<- JR.eq l_requestPath JV.null) then
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
            return JV.null
        let mut l_beginIndex : JV := (JR.asI (<- JR.call l_requestPath "indexOf_1" #[(<- JR.getField this "DOWNLOAD")]))
        let mut l_filePath : JV := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        if JR.truth (<- JR.ge l_beginIndex (JV.int 0)) then
            l_filePath := (<- JR.call l_requestPath "substring_1" #[(<- JR.add l_beginIndex (<- JR.call (<- JR.getField this "DOWNLOAD") "length_0" #[]))])
            pure ()
        else
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
            pure ()
        let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) l_filePath)])
        if JR.truth (JR.not (<- JR.call l_file "exists_0" #[])) then
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
            return JV.null
        let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_authenticationHelper : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[l_hashMap, l_request])
        if JR.truth (<- JR.call l_authenticationHelper "isAuthenticated_0" #[]) then
            if JR.truth (<- JR.call (<- JR.callStatic "AuthenticationHelperUtil" "getInstance_0" #[]) "isAuthorized_2" #[l_authenticationHelper, l_filePath]) then
                l_inputStream := (<- JR.call (<- JR.callStatic "CloudStreamUtil" "getInstance_0" #[]) "getFile_1" #[l_file])
                let mut l_contentType : JV := (<- JR.call (<- JR.callInherited this "DownloadFileServlet" "getServletContext_0" #[]) "getMimeType_1" #[(<- JR.call l_file "getName_0" #[])])
                if JR.truth (<- JR.eq l_contentType JV.null) then
                    l_contentType := (JV.str "application/octet-stream")
                    pure ()
                let _ := (<- JR.call l_response "reset_0" #[])
                let _ := (<- JR.call l_response "setBufferSize_1" #[(<- JR.getField this "DEFAULT_BUFFER_SIZE")])
                let _ := (<- JR.call l_response "setContentType_1" #[l_contentType])
                let _ := (<- JR.call l_response "setHeader_2" #[(JV.str "Content-Length"), (<- JR.callStatic "String" "valueOf_1" #[(<- JR.call l_file "length_0" #[])])])
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "attachment; filename=\"")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getName_0" #[])])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "QUOTE")])
                let _ := (<- JR.call l_response "setHeader_2" #[(JV.str "Content-Disposition"), (<- JR.call l_stringBuffer "toString_0" #[])])
                let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "get_3" #[l_inputStream, (<- JR.call l_response "getOutputStream_0" #[]), (<- JR.newArray "B" 1 #[(JV.int 16348)])])
                pure ()
            else
                let _ := (<- JR.call l_response "sendError_2" #[(<- JR.getStatic "HttpServletResponse" "SC_UNAUTHORIZED"), (JV.str "You are not Authorized")])
                pure ()
            pure ()
        else
            let _ := (<- JR.call l_response "sendError_2" #[(<- JR.getStatic "HttpServletResponse" "SC_UNAUTHORIZED"), (JV.str "Please Login")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "processRequest()"), l_e])
                pure ()
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
            pure ()
        else
            throw jex0
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[(<- JR.call l_response "getOutputStream_0" #[])])
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_inputStream])) then
            pure ()
        pure ()
    pure JV.null


def m_doGet_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "processRequest_2" #[l_request, l_response])
    pure JV.null


def m_doPost_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    let _ := (<- JR.call this "processRequest_2" #[l_request, l_response])
    pure JV.null


def m_getServletInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.str "Serves Up Cloud Files")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HttpServlet" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DownloadFileServlet",
    javaName := "org.allbinary.servlet.file.DownloadFileServlet",
    super := "HttpServlet",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("DOWNLOAD", JV.null), ("DEFAULT_BUFFER_SIZE", (JV.int 0))],
    statics := #[],
    methods := #[
        ("processRequest_2", #["HttpServletRequest", "HttpServletResponse"], false, m_processRequest_2), 
        ("doGet_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doGet_2), 
        ("doPost_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doPost_2), 
        ("getServletInfo_0", #[], false, m_getServletInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DownloadFileServlet


