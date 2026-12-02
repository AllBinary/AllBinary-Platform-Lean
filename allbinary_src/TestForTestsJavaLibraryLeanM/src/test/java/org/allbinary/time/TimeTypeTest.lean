-- Generated Code Do Not Modify
-- package org.allbinary.time
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeTypeTest

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_millisForHourLocal_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hour : JV := (JR.asI (JR.arg jargs 0))
    let mut l_cal : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let _ := (<- JR.call l_cal "set_2" #[(<- JR.getStatic "Calendar" "HOUR_OF_DAY"), l_hour])
    let _ := (<- JR.call l_cal "set_2" #[(<- JR.getStatic "Calendar" "MINUTE"), (JV.int 0)])
    let _ := (<- JR.call l_cal "set_2" #[(<- JR.getStatic "Calendar" "SECOND"), (JV.int 0)])
    let _ := (<- JR.call l_cal "set_2" #[(<- JR.getStatic "Calendar" "MILLISECOND"), (JV.int 0)])
    return (JR.asJ (<- JR.call l_cal "getTimeInMillis_0" #[]))


def m_isNight_returnsTrue_for_hours_less_than_6_0 (this : JV) (jargs : Array JV) : JM JV := do
    for jeach0 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3), (JV.int 4), (JV.int 5)])) do
        let mut l_h : JV := jeach0
        let mut l_util : JV := (<- JR.new "TimeTypeTest_TestableTimeTypeUtil" #[l_h])
        let _ := (<- JR.callStatic "Assertions" "assertTrue_2" #[(<- JR.call l_util "isNight_0" #[]), (<- JR.concat (JV.str "Expected night for hour=") l_h)])
        pure ()
    pure JV.null


def m_isNight_returnsTrue_for_hours_greater_than_18_0 (this : JV) (jargs : Array JV) : JM JV := do
    for jeach1 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 19), (JV.int 20), (JV.int 21), (JV.int 22), (JV.int 23)])) do
        let mut l_h : JV := jeach1
        let mut l_util : JV := (<- JR.new "TimeTypeTest_TestableTimeTypeUtil" #[l_h])
        let _ := (<- JR.callStatic "Assertions" "assertTrue_2" #[(<- JR.call l_util "isNight_0" #[]), (<- JR.concat (JV.str "Expected night for hour=") l_h)])
        pure ()
    pure JV.null


def m_isNight_returnsFalse_for_boundary_hours_6_and_18_0 (this : JV) (jargs : Array JV) : JM JV := do
    for jeach2 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 6), (JV.int 18)])) do
        let mut l_h : JV := jeach2
        let mut l_util : JV := (<- JR.new "TimeTypeTest_TestableTimeTypeUtil" #[l_h])
        let _ := (<- JR.callStatic "Assertions" "assertFalse_2" #[(<- JR.call l_util "isNight_0" #[]), (<- JR.concat (JV.str "Expected day for boundary hour=") l_h)])
        pure ()
    pure JV.null


def m_getNightOrDay_returns_expected_label_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_nightUtil : JV := (<- JR.new "TimeTypeTest_TestableTimeTypeUtil" #[(JV.int 0)])
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(<- JR.getField l_nightUtil "NIGHT"), (<- JR.call l_nightUtil "getNightOrDay_0" #[])])
    let mut l_dayUtil : JV := (<- JR.new "TimeTypeTest_TestableTimeTypeUtil" #[(JV.int 12)])
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(<- JR.getField l_dayUtil "DAY"), (<- JR.call l_dayUtil "getNightOrDay_0" #[])])
    pure JV.null


def m_getHourOfDay_long_converts_epoch_to_local_hour_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (<- JR.new "TimeTypeUtil" #[])
    for jeach3 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 0), (JV.int 6), (JV.int 12), (JV.int 18), (JV.int 23)])) do
        let mut l_h : JV := jeach3
        let mut l_millis : JV := (JR.asJ (<- JR.callStatic "TimeTypeTest" "millisForHourLocal_1" #[l_h]))
        let _ := (<- JR.callStatic "Assertions" "assertEquals_3" #[l_h, (<- JR.call l_util "getHourOfDay_1" #[l_millis]), (<- JR.concat (JV.str "Hour mismatch for h=") l_h)])
        pure ()
    pure JV.null


def m_isNight_long_expected_ranges_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (<- JR.new "TimeTypeUtil" #[])
    for jeach4 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 0), (JV.int 1), (JV.int 2), (JV.int 3), (JV.int 4), (JV.int 5), (JV.int 19), (JV.int 20), (JV.int 21), (JV.int 22), (JV.int 23)])) do
        let mut l_h : JV := jeach4
        let mut l_millis : JV := (JR.asJ (<- JR.callStatic "TimeTypeTest" "millisForHourLocal_1" #[l_h]))
        let _ := (<- JR.callStatic "Assertions" "assertTrue_2" #[(<- JR.call l_util "isNight_1" #[l_millis]), (<- JR.concat (JV.str "Expected night for hour=") l_h)])
        pure ()
    for jeach5 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 6), (JV.int 7), (JV.int 12), (JV.int 18)])) do
        let mut l_h : JV := jeach5
        let mut l_millis : JV := (JR.asJ (<- JR.callStatic "TimeTypeTest" "millisForHourLocal_1" #[l_h]))
        let _ := (<- JR.callStatic "Assertions" "assertFalse_2" #[(<- JR.call l_util "isNight_1" #[l_millis]), (<- JR.concat (JV.str "Expected day for hour=") l_h)])
        pure ()
    pure JV.null


def m_getNightOrDay_long_consistency_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (<- JR.new "TimeTypeUtil" #[])
    let mut l_nightMillis : JV := (JR.asJ (<- JR.callStatic "TimeTypeTest" "millisForHourLocal_1" #[(JV.int 0)]))
    let mut l_dayMillis : JV := (JR.asJ (<- JR.callStatic "TimeTypeTest" "millisForHourLocal_1" #[(JV.int 12)]))
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(<- JR.getField l_util "NIGHT"), (<- JR.call l_util "getNightOrDay_1" #[l_nightMillis])])
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(<- JR.getField l_util "DAY"), (<- JR.call l_util "getNightOrDay_1" #[l_dayMillis])])
    pure JV.null


def m_boundaries_day_for_long_based_api_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (<- JR.new "TimeTypeUtil" #[])
    for jeach6 in (<- JR.elements (<- JR.arrayOf "I" #[(JV.int 6), (JV.int 18)])) do
        let mut l_h : JV := jeach6
        let mut l_millis : JV := (JR.asJ (<- JR.callStatic "TimeTypeTest" "millisForHourLocal_1" #[l_h]))
        let _ := (<- JR.callStatic "Assertions" "assertFalse_1" #[(<- JR.call l_util "isNight_1" #[l_millis])])
        let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(<- JR.getField l_util "DAY"), (<- JR.call l_util "getNightOrDay_1" #[l_millis])])
        pure ()
    pure JV.null


def m_constants_accessible_and_stable_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_util : JV := (<- JR.new "TimeTypeUtil" #[])
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(JV.str "Night"), (<- JR.getField l_util "NIGHT")])
    let _ := (<- JR.callStatic "Assertions" "assertEquals_2" #[(JV.str "Day"), (<- JR.getField l_util "DAY")])
    pure JV.null


def m_getInstance_returns_same_singleton_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_a : JV := (<- JR.callStatic "TimeTypeUtil" "getInstance_0" #[])
    let mut l_b : JV := (<- JR.callStatic "TimeTypeUtil" "getInstance_0" #[])
    let _ := (<- JR.callStatic "Assertions" "assertSame_2" #[l_a, l_b])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TimeTypeTest",
    javaName := "org.allbinary.time.TimeTypeTest",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("millisForHourLocal_1", #["int"], true, m_millisForHourLocal_1), 
        ("isNight_returnsTrue_for_hours_less_than_6_0", #[], false, m_isNight_returnsTrue_for_hours_less_than_6_0), 
        ("isNight_returnsTrue_for_hours_greater_than_18_0", #[], false, m_isNight_returnsTrue_for_hours_greater_than_18_0), 
        ("isNight_returnsFalse_for_boundary_hours_6_and_18_0", #[], false, m_isNight_returnsFalse_for_boundary_hours_6_and_18_0), 
        ("getNightOrDay_returns_expected_label_0", #[], false, m_getNightOrDay_returns_expected_label_0), 
        ("getHourOfDay_long_converts_epoch_to_local_hour_0", #[], false, m_getHourOfDay_long_converts_epoch_to_local_hour_0), 
        ("isNight_long_expected_ranges_0", #[], false, m_isNight_long_expected_ranges_0), 
        ("getNightOrDay_long_consistency_0", #[], false, m_getNightOrDay_long_consistency_0), 
        ("boundaries_day_for_long_based_api_0", #[], false, m_boundaries_day_for_long_based_api_0), 
        ("constants_accessible_and_stable_0", #[], false, m_constants_accessible_and_stable_0), 
        ("getInstance_returns_same_singleton_0", #[], false, m_getInstance_returns_same_singleton_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeTypeTest


namespace jclass_TimeTypeTest_TestableTimeTypeUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHourOfDay_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "hour"))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hour : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "TimeTypeUtil" this #[]
    let _ <- jfields this
    JR.setField this "hour" (JR.asI l_hour)
    pure this

initialize JR.registerClass {
    name := "TimeTypeTest_TestableTimeTypeUtil",
    javaName := "org.allbinary.time.TimeTypeTest$TestableTimeTypeUtil",
    super := "TimeTypeUtil",
    interfaces := #[],
    isInterface := false,
    fields := #[("hour", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getHourOfDay_0", #[], false, m_getHourOfDay_0), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeTypeTest_TestableTimeTypeUtil


