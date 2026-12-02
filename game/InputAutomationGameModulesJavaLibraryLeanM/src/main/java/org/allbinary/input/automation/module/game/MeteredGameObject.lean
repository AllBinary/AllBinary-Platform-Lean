-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.game
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MeteredGameObject

def jfields (this : JV) : JM JV := do
    JR.setField this "good" (JV.bool false)
    JR.setField this "dropping" (JV.bool false)
    JR.setField this "RATIOS_LABEL" (JV.str "Ratios: ")
    JR.setField this "IS_GOOD_LABEL" (JV.str "isGood: ")
    JR.setField this "IS_DROPPPING_LABEL" (JV.str "isDropping: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isGood_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "good")


def m_setGood_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_good : JV := (JR.arg jargs 0)
    JR.setField this "good" l_good
    pure JV.null


def m_isDropping_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "dropping")


def m_setDropping_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dropping : JV := (JR.arg jargs 0)
    JR.setField this "dropping" l_dropping
    pure JV.null


def m_getRatios_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ratios")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "RATIOS_LABEL")])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.call this "getRatios_0" #[])))) then break
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.aget (<- JR.call this "getRatios_0" #[]) l_index) "toString_0" #[])])
            if JR.truth (<- JR.lt l_index (<- JR.sub (<- JR.alen (<- JR.call this "getRatios_0" #[])) (JV.int 1))) then
                let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "COMMA_SEP")])
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IS_GOOD_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isGood_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField l_commonSeps "NEW_LINE")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "IS_DROPPPING_LABEL")])
    let _ := (<- JR.call l_stringBuffer "appendboolean_1" #[(<- JR.call this "isDropping_0" #[])])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_setRatios_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ratios : JV := (JR.arg jargs 0)
    JR.setField this "ratios" l_ratios
    pure JV.null


def m_getMinX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "minX")


def m_setMinX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_minX : JV := (JR.arg jargs 0)
    JR.setField this "minX" l_minX
    pure JV.null


def m_getMaxX_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "maxX")


def m_setMaxX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxX : JV := (JR.arg jargs 0)
    JR.setField this "maxX" l_maxX
    pure JV.null


def m_getY_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "y")


def m_setY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_y : JV := (JR.arg jargs 0)
    JR.setField this "y" l_y
    pure JV.null


def m_getSize_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "size")


def m_setSize_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_size : JV := (JR.arg jargs 0)
    JR.setField this "size" l_size
    pure JV.null


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bufferedImage : JV := (JR.arg jargs 0)
    let mut l_minX : JV := (JR.arg jargs 1)
    let mut l_maxX : JV := (JR.arg jargs 2)
    let mut l_y : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setRatios_1" #[(<- JR.newArray "L" 1 #[(<- JR.alen l_bufferedImage)])])
    let _ := (<- JR.call this "setMinX_1" #[l_minX])
    let _ := (<- JR.call this "setMaxX_1" #[l_maxX])
    let _ := (<- JR.call this "setY_1" #[l_y])
    let _ := (<- JR.call this "setSize_1" #[(<- JR.sub l_maxX l_minX)])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_bufferedImage))) then break
            let mut l_nominator : JV := (JR.asD (<- JR.callStatic "GraphicsAnalysisUtil" "getNominator_4" #[(<- JR.aget l_bufferedImage l_index), (<- JR.call this "getMinX_0" #[]), (<- JR.call this "getMaxX_0" #[]), (<- JR.call this "getY_0" #[])]))
            JR.aset (<- JR.call this "getRatios_0" #[]) l_index (<- JR.new "Double" #[(<- JR.div l_nominator (<- JR.call this "getSize_0" #[]))])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.gt (<- JR.call (<- JR.aget (<- JR.call this "getRatios_0" #[]) (<- JR.sub (<- JR.alen l_bufferedImage) (JV.int 1))) "doubleValue_0" #[]) (JR.toD (JV.float 0.93))) then
        let _ := (<- JR.call this "setGood_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call this "setGood_1" #[(JV.bool false)])
        pure ()
    if JR.truth (<- JR.lt (<- JR.call (<- JR.aget (<- JR.call this "getRatios_0" #[]) (<- JR.sub (<- JR.alen l_bufferedImage) (JV.int 1))) "doubleValue_0" #[]) (<- JR.call (<- JR.aget (<- JR.call this "getRatios_0" #[]) (JV.int 0)) "doubleValue_0" #[])) then
        let _ := (<- JR.call this "setDropping_1" #[(JV.bool true)])
        pure ()
    else
        let _ := (<- JR.call this "setDropping_1" #[(JV.bool false)])
        pure ()
    pure this

initialize JR.registerClass {
    name := "MeteredGameObject",
    javaName := "org.allbinary.input.automation.module.game.MeteredGameObject",
    super := "Object",
    interfaces := #["MeteredGameObjectInterface"],
    isInterface := false,
    fields := #[("ratios", JV.null), ("good", (JV.bool false)), ("dropping", (JV.bool false)), ("minX", JV.null), ("maxX", JV.null), ("y", JV.null), ("size", JV.null), ("RATIOS_LABEL", JV.null), ("IS_GOOD_LABEL", JV.null), ("IS_DROPPPING_LABEL", JV.null)],
    statics := #[],
    methods := #[
        ("isGood_0", #[], false, m_isGood_0), 
        ("setGood_1", #["boolean"], false, m_setGood_1), 
        ("isDropping_0", #[], false, m_isDropping_0), 
        ("setDropping_1", #["boolean"], false, m_setDropping_1), 
        ("getRatios_0", #[], false, m_getRatios_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("setRatios_1", #["DoubleArr"], false, m_setRatios_1), 
        ("getMinX_0", #[], false, m_getMinX_0), 
        ("setMinX_1", #["Integer"], false, m_setMinX_1), 
        ("getMaxX_0", #[], false, m_getMaxX_0), 
        ("setMaxX_1", #["Integer"], false, m_setMaxX_1), 
        ("getY_0", #[], false, m_getY_0), 
        ("setY_1", #["Integer"], false, m_setY_1), 
        ("getSize_0", #[], false, m_getSize_0), 
        ("setSize_1", #["Integer"], false, m_setSize_1), 
        ("jinit_4", #["BufferedImageArr", "Integer", "Integer", "Integer"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MeteredGameObject


