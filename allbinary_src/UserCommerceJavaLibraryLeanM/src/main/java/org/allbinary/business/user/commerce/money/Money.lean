-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Money

def jfields (this : JV) : JM JV := do
    JR.setField this "DEFAULT_CURRENCY" (JV.str "USD")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_isValid_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.cand (<- JR.cand (<- JR.ne (<- JR.getField this "units") JV.null) (do pure (<- JR.gt (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) (JV.long 0)))) (do pure (<- JR.lt (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) (<- JR.getStatic "Long" "MAX_VALUE")))) then
        return (JV.bool true)
    else
        return (JV.bool false)
    pure JV.null


def m_add_1_Money (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_moreMoney : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "add_1" #[(<- JR.call l_moreMoney "toString_0" #[])])
    pure JV.null


def m_add_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_usDollarStr : JV := (JR.arg jargs 0)
    JR.setField this "units" (<- JR.new "Long" #[(<- JR.add (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) (<- JR.call this "convertUsdToUnits_1" #[l_usDollarStr]))])
    pure JV.null


def m_subtract_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_usDollarStr : JV := (JR.arg jargs 0)
    JR.setField this "units" (<- JR.new "Long" #[(<- JR.sub (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) (<- JR.call this "convertUsdToUnits_1" #[l_usDollarStr]))])
    pure JV.null


def m_multiply_1_Float (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_multiplier : JV := (JR.arg jargs 0)
    JR.setField this "units" (<- JR.new "Long" #[(<- JR.call (<- JR.new "Float" #[(<- JR.mul (JR.toF (<- JR.call (<- JR.getField this "units") "longValue_0" #[])) (<- JR.call l_multiplier "floatValue_0" #[]))]) "longValue_0" #[])])
    pure JV.null


def m_multiply_1_int (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_multiplier : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "units" (<- JR.new "Long" #[(<- JR.mul (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) (JR.toJ l_multiplier))])
    pure JV.null


def m_convertUnitsTo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currency : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    if JR.truth (<- JR.eq (<- JR.call l_currency "compareTo_1" #[(<- JR.getField this "DEFAULT_CURRENCY")]) (JV.int 0)) then
        let mut l_dollar : JV := (JR.asJ (<- JR.div (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) (JV.long 100)))
        let mut l_cents : JV := (JR.asJ (<- JR.sub (<- JR.call (<- JR.getField this "units") "longValue_0" #[]) ((<- JR.mul l_dollar (JV.long 100)))))
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.new "Long" #[l_dollar]) "toString_0" #[])])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
        if JR.truth (<- JR.lt l_cents (JV.long 10)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "ZERO")])
            pure ()
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.call (<- JR.new "Long" #[l_cents]) "toString_0" #[])])
        pure ()
    return (<- JR.call l_stringBuffer "toString_0" #[])


def m_convertUsdToUnits_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_usDollarStr : JV := (JR.arg jargs 0)
    let mut l_localUnit : JV := (JR.asJ (JV.long 0))
    let mut l_index : JV := (JR.asI (<- JR.call l_usDollarStr "indexOf_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")]))
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_dollarStr : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    let mut l_centsStr : JV := (<- JR.getField l_stringUtil "EMPTY_STRING")
    if JR.truth (<- JR.lt l_index (JV.int 1)) then
        l_dollarStr := (<- JR.new "String" #[l_usDollarStr])
        l_centsStr := (JV.str "00")
        pure ()
    else
        l_dollarStr := (<- JR.new "String" #[(<- JR.call l_usDollarStr "substring_2" #[(JV.int 0), l_index])])
        l_centsStr := (<- JR.new "String" #[(<- JR.call l_usDollarStr "substring_1" #[(<- JR.add l_index (JV.int 1))])])
        pure ()
    l_localUnit := (JR.asJ (<- JR.call (<- JR.new "Long" #[(<- JR.mul (<- JR.call (<- JR.new "Long" #[l_dollarStr]) "longValue_0" #[]) (JV.long 100))]) "longValue_0" #[]))
    l_localUnit := (JR.castLike l_localUnit (<- JR.add l_localUnit (<- JR.call (<- JR.new "Long" #[l_centsStr]) "longValue_0" #[])))
    return (JR.asJ l_localUnit)


def m_getUnits_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (<- JR.call (<- JR.getField this "units") "longValue_0" #[]))


def m_getUnitsLong_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "units")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "String" #[(<- JR.call this "convertUnitsTo_1" #[(<- JR.getField this "DEFAULT_CURRENCY")])])


def jinit_1_Money (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_money : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "units" (<- JR.new "Long" #[(<- JR.call l_money "getUnits_0" #[])])
    pure this


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "units" (<- JR.new "Long" #[(JV.int 0)])
    pure this


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_usDollarStr : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.cand (<- JR.ne l_usDollarStr JV.null) (do pure (<- JR.call (<- JR.callStatic "StringValidationUtil" "getInstance_0" #[]) "isNumber_1" #[l_usDollarStr]))) then
        JR.setField this "units" (<- JR.new "Long" #[(<- JR.call this "convertUsdToUnits_1" #[l_usDollarStr])])
        pure ()
    pure this


def jinit_1_long (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_units : JV := (JR.asJ (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "units" (<- JR.new "Long" #[l_units])
    pure this

initialize JR.registerClass {
    name := "Money",
    javaName := "org.allbinary.business.user.commerce.money.Money",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("units", JV.null), ("DEFAULT_CURRENCY", JV.null)],
    statics := #[],
    methods := #[
        ("isValid_0", #[], false, m_isValid_0), 
        ("add_1", #["Money"], false, m_add_1_Money), 
        ("add_1", #["String"], false, m_add_1_String), 
        ("subtract_1", #["String"], false, m_subtract_1), 
        ("multiply_1", #["Float"], false, m_multiply_1_Float), 
        ("multiply_1", #["int"], false, m_multiply_1_int), 
        ("convertUnitsTo_1", #["String"], false, m_convertUnitsTo_1), 
        ("convertUsdToUnits_1", #["String"], false, m_convertUsdToUnits_1), 
        ("getUnits_0", #[], false, m_getUnits_0), 
        ("getUnitsLong_0", #[], false, m_getUnitsLong_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_1", #["Money"], false, jinit_1_Money), 
        ("jinit_0", #[], false, jinit_0), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["long"], false, jinit_1_long)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Money


