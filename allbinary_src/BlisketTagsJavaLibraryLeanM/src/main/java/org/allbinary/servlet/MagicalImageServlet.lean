-- Generated Code Do Not Modify
-- package org.allbinary.servlet
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MagicalImageServlet

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_processRequest_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    let mut l_inputStream : JV := JV.null
    try
        let _ := (<- JR.call (<- JR.callStatic "BlisketServletUtil" "getInstance_0" #[]) "init_1" #[l_request])
        let mut l_requestURI : JV := (<- JR.call l_request "getRequestURI_0" #[])
        let mut l_file : JV := (<- JR.callStatic "AbFile" "createAbFile_1" #[(<- JR.concat (<- JR.callStatic "URLGLOBALS" "getWebappPath_0" #[]) l_requestURI)])
        l_inputStream := (<- JR.call (<- JR.callStatic "CloudStreamUtil" "getInstance_0" #[]) "getFileAnyWhere_1" #[l_file])
        let mut l_outputStream : JV := (<- JR.new "ByteArrayOutputStream" #[(JV.int 8000)])
        let mut l_byteArray : JV := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "getByteArray_3" #[l_inputStream, l_outputStream, (<- JR.newArray "B" 1 #[(JV.int 16384)])])
        let _ := (<- JR.call l_response "setContentType_1" #[(JV.str "image/jpeg;charset=utf-8")])
        let _ := (<- JR.call (<- JR.call l_response "getOutputStream_0" #[]) "write_1" #[l_byteArray])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "VIEWERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getField this "commonStrings") "EXCEPTION"), this, (JV.str "processRequest()"), l_e])
                pure ()
            pure ()
        else
            throw jex0
    finally
        let _ := (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[(<- JR.call l_response "getOutputStream_0" #[])])
        if JR.truth (JR.not (<- JR.call (<- JR.callStatic "StreamUtil" "getInstance_0" #[]) "close_1" #[l_inputStream])) then
            let _ := (<- JR.call l_response "sendError_1" #[(<- JR.getStatic "HttpServletResponse" "SC_NOT_FOUND")])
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
    return (JV.str "Serves Up Image From Local or Cloud")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HttpServlet" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MagicalImageServlet",
    javaName := "org.allbinary.servlet.MagicalImageServlet",
    super := "HttpServlet",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null)],
    statics := #[],
    methods := #[
        ("processRequest_2", #["HttpServletRequest", "HttpServletResponse"], false, m_processRequest_2), 
        ("doGet_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doGet_2), 
        ("doPost_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doPost_2), 
        ("getServletInfo_0", #[], false, m_getServletInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MagicalImageServlet


