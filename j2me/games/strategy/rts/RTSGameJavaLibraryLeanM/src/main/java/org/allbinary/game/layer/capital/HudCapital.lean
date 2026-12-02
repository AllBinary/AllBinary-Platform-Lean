-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.capital
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_HudCapital

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_removeMoney_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "Capital" this "removeMoney_1" #[l_points])
    let _ := (<- JR.call (<- JR.getField this "capitalGraphic") "reduce_1" #[l_points])
    pure JV.null


def m_getTotalMoney_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "capitalGraphic") "get_0" #[]))


def m_addMoney_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_points : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "Capital" this "addMoney_1" #[l_points])
    let _ := (<- JR.call (<- JR.getField this "capitalGraphic") "add_1" #[l_points])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_moneyGraphic : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Capital" this #[]
    let _ <- jfields this
    JR.setField this "capitalGraphic" l_moneyGraphic
    pure this

initialize JR.registerClass {
    name := "HudCapital",
    javaName := "org.allbinary.game.layer.capital.HudCapital",
    super := "Capital",
    interfaces := #[],
    isInterface := false,
    fields := #[("capitalGraphic", JV.null)],
    statics := #[],
    methods := #[
        ("removeMoney_1", #["int"], false, m_removeMoney_1), 
        ("getTotalMoney_0", #[], false, m_getTotalMoney_0), 
        ("addMoney_1", #["int"], false, m_addMoney_1), 
        ("jinit_1", #["NumberStringHud"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_HudCapital


