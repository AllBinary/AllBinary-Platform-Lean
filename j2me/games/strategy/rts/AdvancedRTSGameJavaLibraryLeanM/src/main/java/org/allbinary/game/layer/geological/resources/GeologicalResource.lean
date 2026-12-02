-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.geological.resources
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GeologicalResource

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "setTotal_1" #[(<- JR.getField this "initTotal")])
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_max : JV := (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    if JR.truth (<- JR.gt (<- JR.add (<- JR.call this "getTotal_0" #[]) l_value) l_max) then
        let _ := (<- JR.call this "setTotal_1" #[l_max])
        pure ()
    else
        let _ := (<- JR.call this "setTotal_1" #[(<- JR.add (<- JR.call this "getTotal_0" #[]) l_value)])
        pure ()
    pure JV.null


def m_remove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.lt (<- JR.sub (<- JR.call this "getTotal_0" #[]) l_value) (JV.int 0)) then
        let _ := (<- JR.call this "setTotal_1" #[(JV.int 0)])
        pure ()
    else
        let _ := (<- JR.call this "setTotal_1" #[(<- JR.sub (<- JR.call this "getTotal_0" #[]) l_value)])
        pure ()
    pure JV.null


def m_getTotal_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "total"))


def m_setTotal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_total : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "total" (JR.asI l_total)
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_initTotal : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "initTotal" (JR.asI l_initTotal)
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "GeologicalResource",
    javaName := "org.allbinary.game.layer.geological.resources.GeologicalResource",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("total", (JV.int 0)), ("initTotal", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("add_1", #["int"], false, m_add_1), 
        ("remove_1", #["int"], false, m_remove_1), 
        ("getTotal_0", #[], false, m_getTotal_0), 
        ("setTotal_1", #["int"], false, m_setTotal_1), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GeologicalResource


