-- Generated Code Do Not Modify
-- package org.allbinary.logic.string.regex.replace
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Replace

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "j2seUtil" (<- JR.callStatic "J2SEUtil" "getInstance_0" #[])
    JR.setField this "REPLACERS_" (JV.str "Replacers: ")
    JR.setField this "ALL" (JV.str "all")
    JR.setField this "FOUND_KEY" (JV.str "found key total: ")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_all_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_replace : JV := (JR.arg jargs 0)
    return (<- JR.call this "upTo_2" #[l_replace, (<- JR.getStatic "Integer" "MIN_VALUE")])


def m_upTo_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_replace : JV := (JR.arg jargs 0)
    let mut l_total : JV := (JR.asI (JR.arg jargs 1))
    let mut l_newStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_totalNumberOfReplaces : JV := (JR.asI (JV.int 0))
    let mut l_keys : JV := JV.null
    let mut l_values : JV := JV.null
    let mut l_keyArray : JV := (<- JR.call (<- JR.getField this "j2seUtil") "getHashMapAsArray_1" #[(<- JR.getField this "hashMap")])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 l_size)) then break
            l_keys := (<- JR.aget l_keyArray l_index2)
            l_values := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[l_keys])
            let mut l_foundTotal : JV := (JR.asJ (JV.long 0))
            let mut l_index : JV := (JR.asI (JV.int 0))
            let mut l_nextKey : JV := JV.null
            let mut l_end : JV := (JR.asI (JV.int 0))
            let mut l_nextSecondKey : JV := JV.null
            let mut l_begin2 : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_replace "length_0" #[]))) then break
                let mut l_begin : JV := (JR.asI (<- JR.call l_replace "indexOf_2" #[(<- JR.aget l_keys (JV.int 0)), l_index]))
                if JR.truth (<- JR.ne l_begin (JV.int (-1))) then
                    l_foundTotal := (JR.inc l_foundTotal)
                    if JR.truth (<- JR.eq (<- JR.rem l_foundTotal (JV.long 100)) (JV.long 0)) then
                        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (<- JR.getField this "FOUND_KEY") l_foundTotal)])
                        pure ()
                    l_nextKey := (<- JR.aget l_keys (JV.int 0))
                    l_end := (JR.asI (<- JR.add l_begin (<- JR.call l_nextKey "length_0" #[])))
                    let _ := (<- JR.call l_newStringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_newStringBuffer "length_0" #[])])
                    let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.call l_replace "substring_2" #[(JV.int 0), l_begin])])
                    let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.aget l_values (JV.int 0))])
                    l_index := (JR.asI (<- JR.call l_newStringBuffer "length_0" #[]))
                    let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.call l_replace "substring_2" #[l_end, (<- JR.call l_replace "length_0" #[])])])
                    l_replace := (<- JR.call l_newStringBuffer "toString_0" #[])
                    if JR.truth (<- JR.gt (<- JR.alen l_keys) (JV.int 1)) then
                        l_nextSecondKey := (<- JR.aget l_keys (JV.int 1))
                        l_begin2 := (JR.asI (<- JR.call l_replace "indexOf_2" #[l_nextSecondKey, l_index]))
                        if JR.truth (<- JR.ne l_begin2 (JV.int (-1))) then
                            let mut l_end2 : JV := (JR.asI (<- JR.add l_begin2 (<- JR.call l_nextSecondKey "length_0" #[])))
                            let _ := (<- JR.call l_newStringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_newStringBuffer "length_0" #[])])
                            let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.call l_replace "substring_2" #[(JV.int 0), l_begin2])])
                            let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.aget l_values (JV.int 1))])
                            l_index := (JR.asI (<- JR.call l_newStringBuffer "length_0" #[]))
                            let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.call l_replace "substring_2" #[l_end2, (<- JR.call l_replace "length_0" #[])])])
                            l_replace := (<- JR.call l_newStringBuffer "toString_0" #[])
                            pure ()
                        pure ()
                    l_totalNumberOfReplaces := (JR.inc l_totalNumberOfReplaces)
                    if JR.truth (<- JR.cand (<- JR.ne l_total (<- JR.getStatic "Integer" "MIN_VALUE")) (do pure (<- JR.ge l_totalNumberOfReplaces l_total))) then
                        break
                    pure ()
                else
                    break
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    if JR.truth (<- JR.gt l_totalNumberOfReplaces (JV.int 0)) then
        if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "REPLACE")]) then
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Total Number Of Replaces: ") l_totalNumberOfReplaces), this, (<- JR.getField this "ALL")])
            pure ()
        pure ()
    return l_replace


def m_line_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_replace : JV := (JR.arg jargs 0)
    let mut l_newStringBuffer : JV := (<- JR.new "StringMaker" #[])
    let mut l_totalNumberOfReplaces : JV := (JR.asI (JV.int 0))
    let mut l_key : JV := JV.null
    let mut l_value : JV := JV.null
    let mut l_keyArray : JV := (<- JR.call (<- JR.getField this "j2seUtil") "getHashMapAsArray_1" #[(<- JR.getField this "hashMap")])
    let mut l_size : JV := (JR.asI (<- JR.alen l_keyArray))
    if true then
        let mut l_index2 : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index2 l_size)) then break
            l_key := (<- JR.aget l_keyArray l_index2)
            l_value := (<- JR.call (<- JR.getField this "hashMap") "get_1" #[l_key])
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.call l_replace "length_0" #[]))) then break
                let _ := (<- JR.call l_newStringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_newStringBuffer "length_0" #[])])
                let mut l_begin : JV := (JR.asI (<- JR.call l_replace "indexOf_2" #[l_key, l_index]))
                if JR.truth (<- JR.ne l_begin (JV.int (-1))) then
                    let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.getField this "FOUND_KEY")])
                    let mut l_end : JV := (JR.asI (<- JR.add (<- JR.call l_replace "indexOf_2" #[(JV.char 10), (<- JR.add l_begin (<- JR.call l_key "length_0" #[]))]) (JV.int 1)))
                    if JR.truth (<- JR.ge l_end (JV.int 0)) then
                        let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.call l_replace "substring_2" #[(JV.int 0), l_begin])])
                        l_index := (JR.asI (<- JR.call l_newStringBuffer "length_0" #[]))
                        let _ := (<- JR.call l_newStringBuffer "append_1" #[(<- JR.call l_replace "substring_2" #[l_end, (<- JR.call l_replace "length_0" #[])])])
                        l_replace := (<- JR.call l_newStringBuffer "toString_0" #[])
                        l_totalNumberOfReplaces := (JR.inc l_totalNumberOfReplaces)
                        pure ()
                    pure ()
                else
                    break
                pure ()
            l_index2 := (JR.inc l_index2)
            pure ()
        pure ()
    if JR.truth (<- JR.call (<- JR.getStatic "LogConfigTypes" "LOGGING") "contains_1" #[(<- JR.getField (<- JR.callStatic "LogConfigTypeFactory" "getInstance_0" #[]) "REPLACE")]) then
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (JV.str "Total Number Of Replaces: ") l_totalNumberOfReplaces), this, (<- JR.getField this "ALL")])
        pure ()
    return l_replace


def m_main_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_args : JV := (JR.arg jargs 0)
    try
        let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
        let mut l_appUrlGlobals : JV := (<- JR.new "AppUrlGlobals" #[])
        let _ := (<- JR.call l_appUrlGlobals "setWebappPath_1" #[(JV.str "G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools")])
        let _ := (<- JR.callStatic "URLGLOBALS" "init_1" #[l_appUrlGlobals])
        let mut l_testString : JV := (JV.str "\"super gun\" big tank \"goodgunriflegun")
        let mut l_replace : JV := (<- JR.new "Replace" #[(JV.str "gun"), (JV.str "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz")])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "Old String: ") l_testString)])
        l_testString := (<- JR.call l_replace "all_1" #[l_testString])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "New String: ") l_testString)])
        let mut l_replaceCat : JV := (<- JR.new "Replace" #[(JV.str "abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
        l_testString := (<- JR.call l_replaceCat "all_1" #[l_testString])
        let _ := (<- JR.call (<- JR.getStatic "System" "out") "println_1" #[(<- JR.concat (JV.str "New String: ") l_testString)])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_2_String_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_key : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[(<- JR.arrayOf "L" #[l_key]), (<- JR.arrayOf "L" #[l_value])])
    pure this


def jinit_2_StringArr_StringArr (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keys : JV := (JR.arg jargs 0)
    let mut l_values : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "hashMap" (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call (<- JR.getField this "hashMap") "put_2" #[l_keys, l_values])
    pure this


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hashMap : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "hashMap" l_hashMap
    pure this

initialize JR.registerClass {
    name := "Replace",
    javaName := "org.allbinary.logic.string.regex.replace.Replace",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("j2seUtil", JV.null), ("REPLACERS_", JV.null), ("ALL", JV.null), ("FOUND_KEY", JV.null), ("hashMap", JV.null)],
    statics := #[],
    methods := #[
        ("all_1", #["String"], false, m_all_1), 
        ("upTo_2", #["String", "int"], false, m_upTo_2), 
        ("line_1", #["String"], false, m_line_1), 
        ("main_1", #["StringArr"], true, m_main_1), 
        ("jinit_2", #["String", "String"], false, jinit_2_String_String), 
        ("jinit_2", #["StringArr", "StringArr"], false, jinit_2_StringArr_StringArr), 
        ("jinit_1", #["HashMap"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Replace


