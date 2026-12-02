-- Generated Code Do Not Modify
-- package org.allbinary.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AndroidGameStatistics

def jfields (this : JV) : JM JV := do
    JR.setField this "view" (<- JR.getStatic "BaseViewWrapper" "NULL_VIEW_WRAPPER")
    JR.setField this "ANDROID_STRING_ARRAY" (<- JR.newArray "L" 1 #[(JV.int 14)])
    JR.setField this "TOTAL_ONDRAWS" (JV.str " Total onDraws: ")
    JR.setField this "ONDRAWS_RATE" (JV.str " onDraws(/10) Sec: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_view : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "BaseGameStatistics" this "init_0" #[])
    JR.setField this "view" (<- JR.new "ViewWrapper" #[l_view])
    JR.setField this "totalOnDraws" (JR.asJ (JV.long 0))
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "view") "postInvalidate_0" #[])
    pure JV.null


def m_nextOnDraw_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "totalOnDraws" (JR.inc (<- JR.getField this "totalOnDraws"))
    pure JV.null


def m_toStringArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringArray : JV := (<- JR.callSuper "BaseGameStatistics" this "toStringArray_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen l_stringArray))) then break
            JR.aset (<- JR.getField this "ANDROID_STRING_ARRAY") l_index (<- JR.aget l_stringArray l_index)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_totalTime : JV := (JR.asJ (<- JR.call (<- JR.callInherited this "AndroidGameStatistics" "getTimeDelayHelper_0" #[]) "getElapsed_1" #[(<- JR.getField (<- JR.getInherited this "AndroidGameStatistics" "gameTickTimeDelayHelper") "startTime")]))
    l_totalTime := (JR.asJ ((<- JR.div l_totalTime (JV.long 10000))))
    JR.aset (<- JR.getField this "ANDROID_STRING_ARRAY") (JV.int 10) (<- JR.getField this "TOTAL_ONDRAWS")
    JR.aset (<- JR.getField this "ANDROID_STRING_ARRAY") (JV.int 11) (<- JR.callStatic "Long" "toString_1" #[(<- JR.getField this "totalOnDraws")])
    JR.aset (<- JR.getField this "ANDROID_STRING_ARRAY") (JV.int 12) (<- JR.getField this "ONDRAWS_RATE")
    JR.aset (<- JR.getField this "ANDROID_STRING_ARRAY") (JV.int 13) (<- JR.callStatic "Long" "toString_1" #[(<- JR.div (<- JR.getField this "totalOnDraws") l_totalTime)])
    return (<- JR.getField this "ANDROID_STRING_ARRAY")


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_totalTime : JV := (JR.asJ (<- JR.call (<- JR.callInherited this "AndroidGameStatistics" "getTimeDelayHelper_0" #[]) "getElapsed_1" #[(<- JR.getField (<- JR.getInherited this "AndroidGameStatistics" "gameTickTimeDelayHelper") "startTime")]))
    l_totalTime := (JR.asJ ((<- JR.div l_totalTime (JV.long 1000))))
    if JR.truth (<- JR.gt l_totalTime (JV.long 0)) then
        let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
        let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callSuper "BaseGameStatistics" this "toStringAt_1" #[l_totalTime])])
        if JR.truth (<- JR.gt (<- JR.getField this "totalOnDraws") (JV.long 0)) then
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "TOTAL_ONDRAWS")])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.callStatic "Long" "toString_1" #[(<- JR.getField this "totalOnDraws")])])
            let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField this "ONDRAWS_RATE")])
            let mut l_drawsOverTime : JV := (<- JR.callStatic "Long" "toString_1" #[(<- JR.div (<- JR.getField this "totalOnDraws") l_totalTime)])
            let _ := (<- JR.call l_stringBuffer "append_1" #[l_drawsOverTime])
            pure ()
        return (<- JR.call l_stringBuffer "toString_0" #[])
    else
        return (<- JR.getInherited this "AndroidGameStatistics" "NOT")
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseGameStatistics" this #[]
    let _ <- jfields this
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.alen (<- JR.getField this "ANDROID_STRING_ARRAY")))) then break
            JR.aset (<- JR.getField this "ANDROID_STRING_ARRAY") l_index (<- JR.getField l_stringUtil "EMPTY_STRING")
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "AndroidGameStatistics",
    javaName := "org.allbinary.canvas.AndroidGameStatistics",
    super := "BaseGameStatistics",
    interfaces := #[],
    isInterface := false,
    fields := #[("view", JV.null), ("totalOnDraws", (JV.long 0)), ("ANDROID_STRING_ARRAY", JV.null), ("TOTAL_ONDRAWS", JV.null), ("ONDRAWS_RATE", JV.null)],
    statics := #[],
    methods := #[
        ("initView_1", #["View"], false, m_initView_1), 
        ("process_0", #[], false, m_process_0), 
        ("nextOnDraw_0", #[], false, m_nextOnDraw_0), 
        ("toStringArray_0", #[], false, m_toStringArray_0), 
        ("toString_0", #[], false, m_toString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AndroidGameStatistics


