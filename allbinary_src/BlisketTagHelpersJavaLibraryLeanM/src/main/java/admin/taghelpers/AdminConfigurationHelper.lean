-- Generated Code Do Not Modify
-- package admin.taghelpers
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdminConfigurationHelper

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "No Imp")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "create()")])
            pure ()
        return l_success
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_error : JV := (JV.str "Failed to create table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdminConfigurationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "create()"), l_e])
                pure ()
            return l_error
        else
            throw jex0
    pure JV.null


def m_drop_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "No Imp")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (<- JR.getField (<- JR.getInherited this "AdminConfigurationHelper" "commonStrings") "DROP")])
            pure ()
        return l_success
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_error : JV := (JV.str "Failed to drop table")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdminConfigurationHelper" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "AdminConfigurationHelper" "commonStrings") "DROP"), l_e])
                pure ()
            return l_error
        else
            throw jex1
    pure JV.null


def m_restore_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "No Imp")
        return l_success
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let mut l_error : JV := (JV.str "Failed to restore backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdminConfigurationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "restore()"), l_e])
                pure ()
            return l_error
        else
            throw jex2
    pure JV.null


def m_backup_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_success : JV := (JV.str "Backup Successful")
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGS")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_success, this, (JV.str "backup()")])
            pure ()
        return l_success
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let mut l_error : JV := (JV.str "Failed to make backup")
            if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "SQLTAGSERROR")]) then
                let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "AdminConfigurationHelper" "commonStrings") "EXCEPTION"), this, (JV.str "backup()"), l_e])
                pure ()
            return l_error
        else
            throw jex3
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let mut l_pageContext : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "BasicTable" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AdminConfigurationHelper",
    javaName := "admin.taghelpers.AdminConfigurationHelper",
    super := "BasicTable",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("create_0", #[], false, m_create_0), 
        ("drop_0", #[], false, m_drop_0), 
        ("restore_0", #[], false, m_restore_0), 
        ("backup_0", #[], false, m_backup_0), 
        ("jinit_2", #["HashMap", "PageContext"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdminConfigurationHelper


