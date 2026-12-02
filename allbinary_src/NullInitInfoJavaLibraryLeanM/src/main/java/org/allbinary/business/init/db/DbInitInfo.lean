-- Generated Code Do Not Modify
-- package org.allbinary.business.init.db
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DbInitInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getUrl_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_url : JV := (<- JR.callSuper "DbConnectionInfo" this "getUrl_0" #[])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "Url: ") l_url), this, (JV.str "getUrl")])
    return l_url


def m_write_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_load_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_setHasRead_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_initFileName : JV := (JR.arg jargs 0)
    let mut l_read : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "DbConnectionInfo" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DbInitInfo",
    javaName := "org.allbinary.business.init.db.DbInitInfo",
    super := "DbConnectionInfo",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getUrl_0", #[], false, m_getUrl_0), 
        ("write_0", #[], false, m_write_0), 
        ("load_0", #[], false, m_load_0), 
        ("setHasRead_1", #["boolean"], false, m_setHasRead_1), 
        ("jinit_2", #["String", "boolean"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DbInitInfo


