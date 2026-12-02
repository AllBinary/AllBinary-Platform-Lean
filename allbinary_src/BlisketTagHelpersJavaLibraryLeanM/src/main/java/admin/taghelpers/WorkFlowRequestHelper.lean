-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WorkFlowRequestHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "abeClientInformation" (<- JR.callStatic "ServiceClientInformationInterfaceFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_delete_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.call (<- JR.callStatic "WorkFlowEntityFactory" "getInstance_0" #[]) "create2_0" #[]) "delete_2" #[(<- JR.call (<- JR.getField this "workFlowInterface") "getName_0" #[]), (<- JR.getField l_stringUtil "EMPTY_STRING")])
        let mut l_success : JV := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Successfully Removed the workflow with ") (<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")) (JV.str "= ")) (<- JR.call (<- JR.getField this "workFlowInterface") "getName_0" #[])) (JV.str " from "))
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "delete()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            try
                let mut l_error : JV := (<- JR.concat (<- JR.concat (<- JR.concat (<- JR.concat (JV.str "Failed to remove workflow with ") (<- JR.getField (<- JR.callStatic "WorkFlowData" "getInstance_0" #[]) "NAME")) (JV.str "= ")) (<- JR.call (<- JR.getField this "workFlowInterface") "getName_0" #[])) (JV.str " from "))
                if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e])
                    pure ()
                throw (<- JR.new "Exception" #[l_e])
            catch jex1 =>
                if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
                    let mut l_e2 : JV := jex1
                    let mut l_error : JV := (JV.str "Failed to get data from workflowinterface to set error string")
                    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                        let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "delete()"), l_e2])
                        pure ()
                    return l_error
                else
                    throw jex1
            pure ()
        else
            throw jex0
    pure JV.null


def m_insert_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "New User Successfully added to the Users Table")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "add()")])
            pure ()
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to add User")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "add()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_update_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Updated WorkFlow Successfully")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "update()")])
            pure ()
        return l_success
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to update WorkFlow")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "WorkFlowRequestHelper" "commonStrings") "EXCEPTION"), this, (JV.str "update()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "ModifyTable" this #[]
    let _ <- jfields this
    JR.setField this "workFlowInterface" (<- JR.call (<- JR.callStatic "NewWorkFlowFactory" "getInstance_0" #[]) "getInstance_3" #[(<- JR.getField this "abeClientInformation"), l_hashMap, l_pageContext])
    pure this

initialize JR.registerClass {
    name := "WorkFlowRequestHelper",
    javaName := "admin.taghelpers.WorkFlowRequestHelper",
    super := "ModifyTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("abeClientInformation", JV.null), ("workFlowInterface", JV.null)],
    statics := #[],
    methods := #[
        ("delete_0", #[], false, m_delete_0), 
        ("insert_0", #[], false, m_insert_0), 
        ("update_0", #[], false, m_update_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WorkFlowRequestHelper


