-- Generated Code Do Not Modify
-- package admin.tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicTextEmailTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setSubject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "subject" l_value
    pure JV.null


def m_setBody_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    JR.setField this "body" l_value
    pure JV.null


def m_send_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_propertiesHashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
        let _ := (<- JR.call l_propertiesHashMap "put_2" #[(JV.str "Subject"), (<- JR.getField this "subject")])
        let _ := (<- JR.call l_propertiesHashMap "put_2" #[(JV.str "Body"), (<- JR.getField this "body")])
        let mut l_anyType : JV := (<- JR.call (<- JR.new "BasicTextEmailHelperFactory" #[]) "getInstance_2" #[l_propertiesHashMap, (<- JR.getInherited this "BasicTextEmailTag" "pageContext")])
        let mut l_method : JV := (<- JR.call (<- JR.call l_anyType "getClass_0" #[]) "getMethod_2" #[(JV.str "send"), JV.null])
        let _ := (<- JR.call l_method "invoke_2" #[l_anyType, JV.null])
        return (JV.str "Email Sent")
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to Send Email.")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "BasicTextEmailTag" "commonStrings") "EXCEPTION"), this, (JV.str "send()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "BasicTextEmailTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.call this "send_0" #[])])
        return (JR.asI (<- JR.getInherited this "BasicTextEmailTag" "SKIP_BODY"))
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "BasicTextEmailTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "BasicTextEmailTag" "SKIP_BODY"))
        else
            throw jex1
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomTagSupport" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicTextEmailTag",
    javaName := "admin.tags.BasicTextEmailTag",
    super := "CustomTagSupport",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("subject", JV.null), ("body", JV.null)],
    statics := #[],
    methods := #[
        ("setSubject_1", #["String"], false, m_setSubject_1), 
        ("setBody_1", #["String"], false, m_setBody_1), 
        ("send_0", #[], false, m_send_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicTextEmailTag


