-- Generated Code Do Not Modify
-- package org.allbinary.logic.string
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SpecialCharacterUtil

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    let mut l_commonPhoneStrings : JV := (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[])
    let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    let mut l_hashMap : JV := (<- JR.call (<- JR.callStatic "StdUtil" "getInstance_0" #[]) "createHashMap_0" #[])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "!"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "@"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonPhoneStrings "POUND"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "$"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "%"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "^"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonSeps "AMPERSAND"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonPhoneStrings "STAR"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonSeps "PARENTHESIS_OPEN"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonSeps "PARENTHESIS_CLOSE"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonSeps "DASH"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonSeps "UNDERSCORE"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "MathData" "getInstance_0" #[]) "PLUS"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField l_commonSeps "EQUALS"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "\\"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "|"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str ","), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "<"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str ">"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "?"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "SEPARATOR"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "~"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    let _ := (<- JR.call l_hashMap "put_2" #[(JV.str "`"), (<- JR.getField l_stringUtil "EMPTY_STRING")])
    return l_hashMap


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "SpecialCharacterUtil",
    javaName := "org.allbinary.logic.string.SpecialCharacterUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getHashMap_0", #[], true, m_getHashMap_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SpecialCharacterUtil


