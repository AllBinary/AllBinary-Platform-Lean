-- Generated Code Do Not Modify
-- package org.allbinary.servlet.file
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UploadFileServlet

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processRequest_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    let mut l_isError : JV := (JV.bool false)
    let mut l_inputStream : JV := JV.null
    try
        let _ := (<- JR.call (<- JR.callStatic "BlisketServletUtil" "getInstance_0" #[]) "init_1" #[l_request])
        JR.setField this "requestHashMap" (<- JR.call (<- JR.new "MultipartRequestParams" #[l_request]) "toHashMap_0" #[])
        let mut l_filePath : JV := (<- JR.call (<- JR.getField this "requestHashMap") "get_1" #[(<- JR.getField (<- JR.callStatic "FileUploadData" "getInstance_0" #[]) "UPLOAD_TO_FILE_PATH")])
        if JR.truth (<- JR.eq l_filePath JV.null) then
            l_isError := (JV.bool true)
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
            return JV.null
        let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let mut l_authenticationHelper : JV := (<- JR.call (<- JR.new "AuthenticationHelperFactory" #[]) "getInstance_2" #[l_hashMap, l_request])
        if JR.truth (<- JR.call l_authenticationHelper "isAuthenticated_0" #[]) then
            if JR.truth (<- JR.call (<- JR.callStatic "AuthenticationHelperUtil" "getInstance_0" #[]) "isAuthorized_2" #[l_authenticationHelper, l_filePath]) then
                let _ := (<- JR.call this "saveFile_1" #[l_filePath])
                let _ := (<- JR.call l_response "setContentType_1" #[(JV.str "text/plain")])
                let _ := (<- JR.call (<- JR.call l_response "getOutputStream_0" #[]) "write_1" #[(<- JR.call (JV.str "OK!") "getBytes_0" #[])])
                pure ()
            else
                l_isError := (JV.bool true)
                let _ := (<- JR.call l_response "sendError_2" #[(<- JR.getStatic "HttpServletResponse" "SC_UNAUTHORIZED"), (JV.str "You are not Authorized")])
                pure ()
            pure ()
        else
            l_isError := (JV.bool true)
            let _ := (<- JR.call l_response "sendError_2" #[(<- JR.getStatic "HttpServletResponse" "SC_UNAUTHORIZED"), (JV.str "Please Login")])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "processRequest()"), l_e])
                pure ()
            l_isError := (JV.bool true)
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
            pure ()
        else
            throw jex0
    finally
        if JR.truth (JR.not l_isError) then
            let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[(<- JR.call l_response "getOutputStream_0" #[])])
            pure ()
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_inputStream])) then
            pure ()
        pure ()
    pure JV.null


def m_saveFile_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_filePath : JV := (JR.arg jargs 0)
    let mut l_fileOutputStream : JV := JV.null
    try
        let mut l_fileItem : JV := (<- JR.call (<- JR.getField this "requestHashMap") "get_1" #[(<- JR.getField (<- JR.callStatic "FileUploadData" "getInstance_0" #[]) "FILE_DATA")])
        if JR.truth (<- JR.cand (<- JR.ne l_fileItem JV.null) (do pure (<- JR.gt (<- JR.call l_fileItem "getSize_0" #[]) (JV.int 1)))) then
            JR.setField this "fileName" (<- JR.call (<- JR.callStatic "HttpRequestUtil" "getInstance_0" #[]) "generateFileName_1" #[(<- JR.call l_fileItem "getName_0" #[])])
            if JR.truth (<- JR.cor (<- JR.call l_filePath "endsWith_1" #[(JV.str "/")]) (do pure (<- JR.call l_filePath "endsWith_1" #[(JV.str "\\")]))) then
                l_filePath := (<- JR.concat l_filePath (<- JR.getField this "fileName"))
                pure ()
            let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) l_filePath)])
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "HTTPREQUEST")]) then
                let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Uploaded File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "fileName")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " New File: ")])
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_file "getPath_0" #[])])
                let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (JV.str "saveFile()")])
                pure ()
            let _ := (<- JR.callStatic "HttpFileUploadUtil" "log_1" #[l_fileItem])
            let mut l_byteArray : JV := (<- JR.call l_fileItem "get_0" #[])
            if JR.truth (<- JR.call l_file "isFile_0" #[]) then
                let _ := (<- JR.call l_file "delete_0" #[])
                let _ := (<- JR.call l_file "createNewFile_0" #[])
                pure ()
            l_fileOutputStream := (<- JR.callStatic "AbFileOutputStream" "createFromAbFile_1" #[l_file])
            let _ := (<- JR.call l_fileOutputStream "write_1" #[l_byteArray])
            pure ()
        pure ()
    finally
        if JR.truth (<- JR.ne l_fileOutputStream JV.null) then
            let _ := (<- JR.call l_fileOutputStream "close_0" #[])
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
    return (JV.str "Upload Cloud Files")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HttpServlet" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UploadFileServlet",
    javaName := "org.allbinary.servlet.file.UploadFileServlet",
    super := "HttpServlet",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("requestHashMap", JV.null), ("fileName", JV.null)],
    statics := #[],
    methods := #[
        ("processRequest_2", #["HttpServletRequest", "HttpServletResponse"], false, m_processRequest_2), 
        ("saveFile_1", #["String"], false, m_saveFile_1), 
        ("doGet_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doGet_2), 
        ("doPost_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doPost_2), 
        ("getServletInfo_0", #[], false, m_getServletInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UploadFileServlet


