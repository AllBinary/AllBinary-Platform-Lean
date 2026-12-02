-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefronts
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicStoreFrontsEntity

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "tableName_BasicStoreFrontsEntity" (JV.str "storefronts")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getStoreFrontInterface_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_keysAndValues : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_keysAndValues "put_2" #[(<- JR.getField (<- JR.callStatic "StoreFrontData" "getInstance_0" #[]) "NAME"), l_name])
    let mut l_storeHashMap : JV := (<- JR.callSuper "InitSql" this "getRow_1" #[l_keysAndValues])
    if JR.truth (<- JR.eq l_storeHashMap JV.null) then
        throw (<- JR.new "Exception" #[(<- JR.concat (JV.str "No Such Store: ") l_name)])
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "FACTORYERROR")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "StoreFront: ") (<- JR.call l_storeHashMap "toString_0" #[])), this, (JV.str "getStore()")])
        pure ()
    return (<- JR.new "BasicStoreFront" #[l_storeHashMap])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "InitSql" this #[(<- JR.new "UserDbInitInfo" #[])]
    let _ <- jfields this
    let _ := (<- JR.callInherited this "BasicStoreFrontsEntity" "setTable_1" #[(<- JR.getField this "tableName_BasicStoreFrontsEntity")])
    pure this

initialize JR.registerClass {
    name := "BasicStoreFrontsEntity",
    javaName := "org.allbinary.business.context.modules.storefronts.BasicStoreFrontsEntity",
    super := "InitSql",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("tableName_BasicStoreFrontsEntity", JV.null)],
    statics := #[],
    methods := #[
        ("getStoreFrontInterface_1", #["String"], false, m_getStoreFrontInterface_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicStoreFrontsEntity


