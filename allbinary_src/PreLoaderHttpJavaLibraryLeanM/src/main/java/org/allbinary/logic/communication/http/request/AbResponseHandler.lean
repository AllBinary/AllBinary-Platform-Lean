-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.http.request
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbResponseHandler

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_sendJspTagRedirect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_e : JV := (JR.arg jargs 1)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
            let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Jsp Tag Exception"), (JV.str "AbResponseHandler"), (JV.str "sendJspRedirect()"), l_e])
            pure ()
        let _ := (<- JR.callStatic "AbResponseHandler" "sendRedirect_2" #[l_pageContext, (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "ERRORPAGE")])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e2 : JV := jex0
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Exception in Redirect Handling"), (JV.str "AbResponseHandler"), (JV.str "sendJspRedirect"), l_e])
                pure ()
            throw (<- JR.new "JspTagException" #[])
        else
            throw jex0
    pure JV.null


def m_sendServletRedirect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_e : JV := (JR.arg jargs 1)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
            let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Jsp Tag Exception"), (JV.str "AbResponseHandler"), (JV.str "sendJspRedirect()"), l_e])
            pure ()
        let _ := (<- JR.callStatic "AbResponseHandler" "sendRedirect_2" #[l_pageContext, (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "ERRORPAGE")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e2 : JV := jex1
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Exception in Redirect Handling"), (JV.str "AbResponseHandler"), (JV.str "sendJspRedirect"), l_e])
                pure ()
            throw (<- JR.new "ServletException" #[])
        else
            throw jex1
    pure JV.null


def m_sendJspTagLicensingRedirect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_e : JV := (JR.arg jargs 1)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
            let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Licensing Exception"), (JV.str "AbResponseHandler"), (JV.str "sendJspTagLicensingRedirect()"), l_e])
            pure ()
        let _ := (<- JR.callStatic "AbResponseHandler" "sendRedirect_2" #[l_pageContext, (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "LICENSEERRORPAGE")])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e2 : JV := jex2
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Exception in Redirect Handling"), (JV.str "AbResponseHandler"), (JV.str "sendJspTagLicensingRedirect"), l_e])
                pure ()
            throw (<- JR.new "JspTagException" #[])
        else
            throw jex2
    pure JV.null


def m_sendServletLicensingRedirect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_e : JV := (JR.arg jargs 1)
    let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGERROR")]) then
            let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Licensing Exception"), (JV.str "AbResponseHandler"), (JV.str "sendServletLicensingRedirect()"), l_e])
            pure ()
        let _ := (<- JR.callStatic "AbResponseHandler" "sendRedirect_2" #[l_pageContext, (<- JR.getField (<- JR.callStatic "FREEBLISKET_PATH_GLOBALS" "getInstance_0" #[]) "LICENSEERRORPAGE")])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e2 : JV := jex3
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "LICENSINGERROR")]) then
                let _ := (<- JR.call l_logUtil "put_4" #[(JV.str "Exception in Redirect Handling"), (JV.str "AbResponseHandler"), (JV.str "sendServletLicensingRedirect"), l_e])
                pure ()
            throw (<- JR.new "ServletException" #[])
        else
            throw jex3
    pure JV.null


def m_sendRedirect_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pageContext : JV := (JR.arg jargs 0)
    let mut l_page : JV := (JR.arg jargs 1)
    let mut l_request : JV := (<- JR.call l_pageContext "getRequest_0" #[])
    let mut l_response : JV := (<- JR.call l_pageContext "getResponse_0" #[])
    let mut l_requestDispatcher : JV := (<- JR.call l_request "getRequestDispatcher_1" #[l_page])
    if JR.truth (<- JR.call l_response "isCommitted_0" #[]) then
        let _ := (<- JR.call l_response "sendRedirect_1" #[l_page])
        pure ()
    else
        try
            let _ := (<- JR.call l_requestDispatcher "forward_2" #[l_request, l_response])
            pure ()
        catch jex4 =>
            if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
                let mut l_e : JV := jex4
                let _ := (<- JR.call (<- JR.call l_pageContext "getOut_0" #[]) "print_1" #[(<- JR.concat (JV.str "Error: ") l_page)])
                pure ()
            else
                throw jex4
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AbResponseHandler",
    javaName := "org.allbinary.logic.communication.http.request.AbResponseHandler",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("sendJspTagRedirect_2", #["PageContext", "Exception"], true, m_sendJspTagRedirect_2), 
        ("sendServletRedirect_2", #["PageContext", "Exception"], true, m_sendServletRedirect_2), 
        ("sendJspTagLicensingRedirect_2", #["PageContext", "Exception"], true, m_sendJspTagLicensingRedirect_2), 
        ("sendServletLicensingRedirect_2", #["PageContext", "Exception"], true, m_sendServletLicensingRedirect_2), 
        ("sendRedirect_2", #["PageContext", "String"], true, m_sendRedirect_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbResponseHandler


