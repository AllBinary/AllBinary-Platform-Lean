-- Generated Code Do Not Modify
-- package tags
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ModifyTag

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil_ModifyTag" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "ModifyTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "insert"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "ModifyTag" "getHelper_0" #[]), JV.null])
        return l_result
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to insert")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ModifyTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ModifyTag" "commonStrings") "EXCEPTION"), this, (JV.str "insert()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "ModifyTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(<- JR.getField (<- JR.getInherited this "ModifyTag" "commonStrings") "delete"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "ModifyTag" "getHelper_0" #[]), JV.null])
        return l_result
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to delete")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ModifyTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ModifyTag" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_helperClass : JV := (<- JR.call (<- JR.callInherited this "ModifyTag" "getHelper_0" #[]) "getClass_0" #[])
        let mut l_method : JV := (<- JR.call l_helperClass "getMethod_2" #[(JV.str "update"), JV.null])
        let mut l_result : JV := (<- JR.call l_method "invoke_2" #[(<- JR.callInherited this "ModifyTag" "getHelper_0" #[]), JV.null])
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to update")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil_ModifyTag") "put_4" #[(<- JR.getField (<- JR.getInherited this "ModifyTag" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_doStartTag_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            let mut l_request : JV := (<- JR.call (<- JR.getInherited this "ModifyTag" "pageContext") "getRequest_0" #[])
            let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Command: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callInherited this "ModifyTag" "getCommand_0" #[])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str " Request URI: ")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call l_request "getRequestURI_0" #[])])
            let _ := (<- JR.call (<- JR.getField this "logUtil_ModifyTag") "putF_3" #[(<- JR.call l_stringBuffer "toString_0" #[]), this, (<- JR.getField (<- JR.getInherited this "ModifyTag" "tagStrings") "DO_START_TAG")])
            pure ()
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
            pure ()
        if JR.truth (<- JR.ne (<- JR.callInherited this "ModifyTag" "getCommand_0" #[]) JV.null) then
            let _ := (<- JR.callInherited this "ModifyTag" "setHelper_0" #[])
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "ModifyTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField l_commonStrings "INSERT")]) (JV.int 0)) then
                let mut l_output : JV := (<- JR.call this "insert_0" #[])
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                    let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "ModifyTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                    pure ()
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "ModifyTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField l_commonStrings "DELETE")]) (JV.int 0)) then
                    let mut l_output : JV := (<- JR.call this "delete_0" #[])
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                        let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "ModifyTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                        pure ()
                    pure ()
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.callInherited this "ModifyTag" "getCommand_0" #[]) "compareTo_1" #[(<- JR.getField l_commonStrings "UPDATE")]) (JV.int 0)) then
                        let mut l_output : JV := (<- JR.call this "update_0" #[])
                        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAGEXTRAOUTPUT")]) then
                            let _ := (<- JR.call (<- JR.call (<- JR.getInherited this "ModifyTag" "pageContext") "getOut_0" #[]) "print_1" #[(<- JR.concat l_output (JV.str "<br />"))])
                            pure ()
                        pure ()
            pure ()
        return (JR.asI (<- JR.getInherited this "ModifyTag" "EVAL_BODY_INCLUDE"))
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["LicensingException"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagLicensingRedirect_2" #[(<- JR.getInherited this "ModifyTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ModifyTag" "SKIP_BODY"))
        else if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "AbResponseHandler" "sendJspTagRedirect_2" #[(<- JR.getInherited this "ModifyTag" "pageContext"), l_e])
            return (JR.asI (<- JR.getInherited this "ModifyTag" "SKIP_BODY"))
        else
            throw jex3
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_tagHelperFactoryInterface : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "HelperTag" this #[l_tagHelperFactoryInterface]
    let _ <- jfields this
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "JSPTAG")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil_ModifyTag") "putF_3" #[(<- JR.getField (<- JR.getInherited this "ModifyTag" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "ModifyTag" "commonStrings") "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "ModifyTag",
    javaName := "tags.ModifyTag",
    super := "HelperTag",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil_ModifyTag", JV.null)],
    statics := #[],
    methods := #[
        ("insert_0", #[], false, m_insert_0), 
        ("delete_0", #[], false, m_delete_0), 
        ("update_0", #[], false, m_update_0), 
        ("doStartTag_0", #[], false, m_doStartTag_0), 
        ("jinit_1", #["TagHelperFactoryInterface"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ModifyTag


