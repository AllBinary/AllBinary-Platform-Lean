-- Generated Code Do Not Modify
-- package servlet.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RequestHandler

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_config : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "HttpServlet" this "init_1" #[l_config])
    pure JV.null


def m_destroy_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_processRequest_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_request : JV := (JR.arg jargs 0)
    let mut l_response : JV := (JR.arg jargs 1)
    try
        let _ := (<- JR.call l_response "setContentType_1" #[(JV.str "text/html")])
        let mut l_out : JV := (<- JR.call l_response "getWriter_0" #[])
        let mut l_workflowInterface : JV := (<- JR.callStatic "RequestWorkFlowFactory" "getInstance_4" #[l_request, l_response, (<- JR.callInherited this "RequestHandler" "getServletConfig_0" #[]), (<- JR.callInherited this "RequestHandler" "getServletContext_0" #[])])
        if JR.truth (<- JR.ne l_workflowInterface JV.null) then
            let _ := (<- JR.call l_out "print_1" #[(<- JR.call l_workflowInterface "process_0" #[])])
            pure ()
        let _ := (<- JR.call l_out "flush_0" #[])
        let _ := (<- JR.call l_out "close_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["LicensingException"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SERVLETERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Servlet LicensingException"), this, (JV.str "processRequest()"), l_e])
                pure ()
            let _ := (<- JR.call l_response "sendRedirect_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getInherited this "RequestHandler" "abcs") "globals") "URLGLOBALS") "LICENSEERRORPAGE")])
            pure ()
        else if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SERVLETERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(JV.str "Servlet Exception"), this, (JV.str "processRequest()"), l_e])
                pure ()
            let _ := (<- JR.call l_response "sendRedirect_1" #[(<- JR.getField (<- JR.getField (<- JR.getField (<- JR.getInherited this "RequestHandler" "abcs") "globals") "URLGLOBALS") "ERRORPAGE")])
            pure ()
        else
            throw jex0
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
    return (JV.str "WorkFlow Request Handler")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "HttpServlet" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RequestHandler",
    javaName := "servlet.request.RequestHandler",
    super := "HttpServlet",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("init_1", #["ServletConfig"], false, m_init_1), 
        ("destroy_0", #[], false, m_destroy_0), 
        ("processRequest_2", #["HttpServletRequest", "HttpServletResponse"], false, m_processRequest_2), 
        ("doGet_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doGet_2), 
        ("doPost_2", #["HttpServletRequest", "HttpServletResponse"], false, m_doPost_2), 
        ("getServletInfo_0", #[], false, m_getServletInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RequestHandler


