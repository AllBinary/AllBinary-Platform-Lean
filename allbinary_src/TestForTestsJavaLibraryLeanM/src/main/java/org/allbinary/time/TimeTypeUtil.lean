-- Generated Code Do Not Modify
-- package org.allbinary.time
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TimeTypeUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "NIGHT" (JV.str "Night")
    JR.setField this "DAY" (JV.str "Day")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TimeTypeUtil" "instance" (<- JR.new "TimeTypeUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TimeTypeUtil" "instance")


def m_isNight_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hoursOfDay : JV := (JR.asI (<- JR.call this "getHourOfDay_0" #[]))
    return (<- JR.cor (<- JR.lt l_hoursOfDay (JV.int 6)) (do pure (<- JR.gt l_hoursOfDay (JV.int 18))))


def m_getHourOfDay_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    return (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "HOUR_OF_DAY")]))


def m_getNightOrDay_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.cond (<- JR.call this "isNight_0" #[]) (do pure (<- JR.getField this "NIGHT")) (do pure (<- JR.getField this "DAY")))


def m_getHourOfDay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeInMillis : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_calendar : JV := (<- JR.callStatic "Calendar" "getInstance_0" #[])
    let _ := (<- JR.call l_calendar "setTimeInMillis_1" #[l_timeInMillis])
    return (JR.asI (<- JR.call l_calendar "get_1" #[(<- JR.getStatic "Calendar" "HOUR_OF_DAY")]))


def m_isNight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeInMillis : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_hoursOfDay : JV := (JR.asI (<- JR.call this "getHourOfDay_1" #[l_timeInMillis]))
    return (<- JR.cor (<- JR.lt l_hoursOfDay (JV.int 6)) (do pure (<- JR.gt l_hoursOfDay (JV.int 18))))


def m_getNightOrDay_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_timeInMillis : JV := (JR.asJ (JR.arg jargs 0))
    return (<- JR.cond (<- JR.call this "isNight_1" #[l_timeInMillis]) (do pure (<- JR.getField this "NIGHT")) (do pure (<- JR.getField this "DAY")))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TimeTypeUtil",
    javaName := "org.allbinary.time.TimeTypeUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NIGHT", JV.null), ("DAY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("isNight_0", #[], false, m_isNight_0), 
        ("getHourOfDay_0", #[], false, m_getHourOfDay_0), 
        ("getNightOrDay_0", #[], false, m_getNightOrDay_0), 
        ("getHourOfDay_1", #["long"], false, m_getHourOfDay_1), 
        ("isNight_1", #["long"], false, m_isNight_1), 
        ("getNightOrDay_1", #["long"], false, m_getNightOrDay_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TimeTypeUtil


