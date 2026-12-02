-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.capital
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Capital

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTotalMoney_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "value"))


def m_removeMoney_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "value" (JR.castLike (<- JR.getField this "value") (<- JR.sub (<- JR.getField this "value") l_points))
    pure JV.null


def m_addMoney_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "value" (JR.castLike (<- JR.getField this "value") (<- JR.add (<- JR.getField this "value") l_points))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Capital",
    javaName := "org.allbinary.game.layer.capital.Capital",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("value", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTotalMoney_0", #[], false, m_getTotalMoney_0), 
        ("removeMoney_1", #["int"], false, m_removeMoney_1), 
        ("addMoney_1", #["int"], false, m_addMoney_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Capital


