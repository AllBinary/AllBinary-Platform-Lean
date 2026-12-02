-- Generated Code Do Not Modify
-- package org.allbinary.logic.communication.log.config.type
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_LogConfigTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "NO_DESCRIPTION" (JV.str "No Description")
    JR.setField this "AUTHENTICATION" (<- JR.new "LogConfigType" #[(JV.str "Authentication"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "AUTHENTICATIONERROR" (<- JR.new "LogConfigType" #[(JV.str "Authentication Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "CATEGORY" (<- JR.new "LogConfigType" #[(JV.str "Category"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "CATEGORYERROR" (<- JR.new "LogConfigType" #[(JV.str "Category Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "CRYPT" (<- JR.new "LogConfigType" #[(JV.str "Crypt"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "CRYPTERROR" (<- JR.new "LogConfigType" #[(JV.str "Crypt Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "EMAILLOGGING" (<- JR.new "LogConfigType" #[(JV.str "Email"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "EMAILLOGGINGERROR" (<- JR.new "LogConfigType" #[(JV.str "Email Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "ENTITYFACTORYERROR" (<- JR.new "LogConfigType" #[(JV.str "Entity Factory Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "NETBEANS_MODULE" (<- JR.new "LogConfigType" #[(JV.str "NetBeans Module"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "NETBEANS_MODULE_ERROR" (<- JR.new "LogConfigType" #[(JV.str "NetBeans Module Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "FACTORYERROR" (<- JR.new "LogConfigType" #[(JV.str "General Factory Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "FILE" (<- JR.new "LogConfigType" #[(JV.str "File"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "FILEERROR" (<- JR.new "LogConfigType" #[(JV.str "File Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "HTTP" (<- JR.new "LogConfigType" #[(JV.str "HTTP"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "HTTPERROR" (<- JR.new "LogConfigType" #[(JV.str "HTTP Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "HTTPREQUEST" (<- JR.new "LogConfigType" #[(JV.str "Http Request"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "HTTPREQUESTERROR" (<- JR.new "LogConfigType" #[(JV.str "Http Request Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "IDLOGGING" (<- JR.new "LogConfigType" #[(JV.str "ID Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "JSPEXTRAOUTPUT" (<- JR.new "LogConfigType" #[(JV.str "JSP Extra Output"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "JSPTAGEXTRAOUTPUT" (<- JR.new "LogConfigType" #[(JV.str "JSP Tag Extra Output"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "JSPTAG" (<- JR.new "LogConfigType" #[(JV.str "JSP Tag"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "JSPTAGERROR" (<- JR.new "LogConfigType" #[(JV.str "JSP Tag Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "LICENSING" (<- JR.new "LogConfigType" #[(JV.str "Licensing"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "LICENSINGERROR" (<- JR.new "LogConfigType" #[(JV.str "Licensing Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "LOADER" (<- JR.new "LogConfigType" #[(JV.str "Loader"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "LOADERERROR" (<- JR.new "LogConfigType" #[(JV.str "Loader Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "OS" (<- JR.new "LogConfigType" #[(JV.str "OS"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "OSERROR" (<- JR.new "LogConfigType" #[(JV.str "OS Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "PAYMENT" (<- JR.new "LogConfigType" #[(JV.str "Payment"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "PAYMENTERROR" (<- JR.new "LogConfigType" #[(JV.str "Payment Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "PRELOADER" (<- JR.new "LogConfigType" #[(JV.str "PreLoader"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "PRELOADERERROR" (<- JR.new "LogConfigType" #[(JV.str "PreLoader Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "PRODUCTSEARCHLOGGING" (<- JR.new "LogConfigType" #[(JV.str "Product Search Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "PRODUCTSEARCHLOGGINGERROR" (<- JR.new "LogConfigType" #[(JV.str "Product Search Logging Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SERVLET" (<- JR.new "LogConfigType" #[(JV.str "Servlet"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SERVLETERROR" (<- JR.new "LogConfigType" #[(JV.str "Servlet Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SHIPPINGERROR" (<- JR.new "LogConfigType" #[(JV.str "Shipping Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SQLLOGGINGERROR" (<- JR.new "LogConfigType" #[(JV.str "SQL Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SQLLOGGING" (<- JR.new "LogConfigType" #[(JV.str "SQL Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SQLTAGS" (<- JR.new "LogConfigType" #[(JV.str "SQL Tag Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SQLTAGSERROR" (<- JR.new "LogConfigType" #[(JV.str "SQL Tag Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "STYLE" (<- JR.new "LogConfigType" #[(JV.str "Style"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "STYLEERROR" (<- JR.new "LogConfigType" #[(JV.str "Style Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "TAGHELPER" (<- JR.new "LogConfigType" #[(JV.str "Tag Helper"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "TAGHELPERERROR" (<- JR.new "LogConfigType" #[(JV.str "Tag Helper Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "TAGHELPERFACTORY" (<- JR.new "LogConfigType" #[(JV.str "Tag Helper Factory"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "TAGHELPERFACTORYERROR" (<- JR.new "LogConfigType" #[(JV.str "Tag Helper Factory Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "TAX" (<- JR.new "LogConfigType" #[(JV.str "Tax"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "TAXERROR" (<- JR.new "LogConfigType" #[(JV.str "Tax Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "VALIDATION" (<- JR.new "LogConfigType" #[(JV.str "Validation"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "VALIDATIONERROR" (<- JR.new "LogConfigType" #[(JV.str "Validation Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "VIEW" (<- JR.new "LogConfigType" #[(JV.str "View"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "VIEWERROR" (<- JR.new "LogConfigType" #[(JV.str "View Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "VIEWFACTORYERROR" (<- JR.new "LogConfigType" #[(JV.str "View Factory Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "WORKFLOW" (<- JR.new "LogConfigType" #[(JV.str "Workflow"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "WORKFLOWERROR" (<- JR.new "LogConfigType" #[(JV.str "Workflow Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "XMLLOGGING" (<- JR.new "LogConfigType" #[(JV.str "XML Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "XMLLOGGINGERROR" (<- JR.new "LogConfigType" #[(JV.str "XML Logging Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "XSLLOGGING" (<- JR.new "LogConfigType" #[(JV.str "XSL Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "XSLLOGGINGERROR" (<- JR.new "LogConfigType" #[(JV.str "XSL Logging Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "REPLACE" (<- JR.new "LogConfigType" #[(JV.str "Replace"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "REPLACE_INFO" (<- JR.new "LogConfigType" #[(JV.str "Replace Info"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "REPLACEERROR" (<- JR.new "LogConfigType" #[(JV.str "Replace Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SQLLOGGINGPOOL" (<- JR.new "LogConfigType" #[(JV.str "SQL Pool"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "SQLLOGGINGPOOLERROR" (<- JR.new "LogConfigType" #[(JV.str "SQL Pool Error"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "STATICPAGEGENERATIONLOGGING" (<- JR.new "LogConfigType" #[(JV.str "Static Page Generation Logging"), (<- JR.getField this "NO_DESCRIPTION")])
    JR.setField this "STATICPAGEGENERATIONLOGGINGERROR" (<- JR.new "LogConfigType" #[(JV.str "Static Page Generation Logging Error"), (<- JR.getField this "NO_DESCRIPTION")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "LogConfigTypeFactory" "instance" (<- JR.new "LogConfigTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "LogConfigTypeFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "FreeBlisket"), this, (<- JR.getField (<- JR.callStatic "CommonStrings" "getInstance_0" #[]) "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "LogConfigTypeFactory",
    javaName := "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NO_DESCRIPTION", JV.null), ("AUTHENTICATION", JV.null), ("AUTHENTICATIONERROR", JV.null), ("CATEGORY", JV.null), ("CATEGORYERROR", JV.null), ("CRYPT", JV.null), ("CRYPTERROR", JV.null), ("EMAILLOGGING", JV.null), ("EMAILLOGGINGERROR", JV.null), ("ENTITYFACTORYERROR", JV.null), ("NETBEANS_MODULE", JV.null), ("NETBEANS_MODULE_ERROR", JV.null), ("FACTORYERROR", JV.null), ("FILE", JV.null), ("FILEERROR", JV.null), ("HTTP", JV.null), ("HTTPERROR", JV.null), ("HTTPREQUEST", JV.null), ("HTTPREQUESTERROR", JV.null), ("IDLOGGING", JV.null), ("JSPEXTRAOUTPUT", JV.null), ("JSPTAGEXTRAOUTPUT", JV.null), ("JSPTAG", JV.null), ("JSPTAGERROR", JV.null), ("LICENSING", JV.null), ("LICENSINGERROR", JV.null), ("LOADER", JV.null), ("LOADERERROR", JV.null), ("OS", JV.null), ("OSERROR", JV.null), ("PAYMENT", JV.null), ("PAYMENTERROR", JV.null), ("PRELOADER", JV.null), ("PRELOADERERROR", JV.null), ("PRODUCTSEARCHLOGGING", JV.null), ("PRODUCTSEARCHLOGGINGERROR", JV.null), ("SERVLET", JV.null), ("SERVLETERROR", JV.null), ("SHIPPINGERROR", JV.null), ("SQLLOGGINGERROR", JV.null), ("SQLLOGGING", JV.null), ("SQLTAGS", JV.null), ("SQLTAGSERROR", JV.null), ("STYLE", JV.null), ("STYLEERROR", JV.null), ("TAGHELPER", JV.null), ("TAGHELPERERROR", JV.null), ("TAGHELPERFACTORY", JV.null), ("TAGHELPERFACTORYERROR", JV.null), ("TAX", JV.null), ("TAXERROR", JV.null), ("VALIDATION", JV.null), ("VALIDATIONERROR", JV.null), ("VIEW", JV.null), ("VIEWERROR", JV.null), ("VIEWFACTORYERROR", JV.null), ("WORKFLOW", JV.null), ("WORKFLOWERROR", JV.null), ("XMLLOGGING", JV.null), ("XMLLOGGINGERROR", JV.null), ("XSLLOGGING", JV.null), ("XSLLOGGINGERROR", JV.null), ("REPLACE", JV.null), ("REPLACE_INFO", JV.null), ("REPLACEERROR", JV.null), ("SQLLOGGINGPOOL", JV.null), ("SQLLOGGINGPOOLERROR", JV.null), ("STATICPAGEGENERATIONLOGGING", JV.null), ("STATICPAGEGENERATIONLOGGINGERROR", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_LogConfigTypeFactory


