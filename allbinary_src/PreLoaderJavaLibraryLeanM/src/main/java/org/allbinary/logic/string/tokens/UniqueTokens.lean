-- Generated Code Do Not Modify
-- package org.allbinary.logic.string.tokens
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UniqueTokens

def jfields (this : JV) : JM JV := do
    JR.setField this "specialCharacters" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getWhithoutDashesAndSkipNumberOnlyTokens_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringVector : JV := (JR.arg jargs 0)
    try
        let mut l_hashSet : JV := (<- JR.new "HashSet" #[])
        let mut l_index : JV := (JR.asI (JV.int 0))
        let mut l_commonSeps : JV := (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call l_stringVector "size_0" #[]))) then break
            let mut l_keywords : JV := (<- JR.call l_stringVector "get_1" #[l_index])
            let mut l_tokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField l_commonSeps "COMMA")])
            let mut l_keywordVector : JV := (<- JR.call l_tokenizer "getTokensFromString_2" #[l_keywords, (<- JR.new "BasicArrayListD" #[])])
            if true then
                let mut l_forIndex : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_forIndex (<- JR.call l_keywordVector "size_0" #[]))) then break
                    let mut l_cleanString : JV := (<- JR.call l_keywordVector "get_1" #[l_forIndex])
                    l_cleanString := (<- JR.call l_cleanString "trim_0" #[])
                    if JR.truth (<- JR.ne (<- JR.call l_cleanString "indexOf_1" #[(JV.char 45)]) (JV.int (-1))) then
                        l_cleanString := (<- JR.call (<- JR.new "Replace" #[(JV.str "-"), (<- JR.getField l_commonSeps "SPACE")]) "all_1" #[l_cleanString])
                        pure ()
                    let _ := (<- JR.call l_hashSet "add_1" #[l_cleanString])
                    if JR.truth (<- JR.ne (<- JR.call l_cleanString "indexOf_1" #[(JV.char 32)]) (JV.int (-1))) then
                        let mut l_spaceTokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField l_commonSeps "SPACE")])
                        let mut l_subKeywordVector : JV := (<- JR.call l_spaceTokenizer "getTokensFromString_2" #[l_cleanString, (<- JR.new "BasicArrayListD" #[])])
                        if true then
                            let mut l_spaceIndex : JV := (JR.asI (JV.int 0))
                            repeat
                                if !(JR.truth (<- JR.lt l_spaceIndex (<- JR.call l_subKeywordVector "size_0" #[]))) then break
                                let mut l_subCleanString : JV := (<- JR.call l_subKeywordVector "get_1" #[l_spaceIndex])
                                if JR.truth (<- JR.cand (JR.not (<- JR.call this "isSpecialCharacter_1" #[l_subCleanString])) (do pure (JR.not (<- JR.call this "numberOnly_1" #[l_subCleanString])))) then
                                    let _ := (<- JR.call l_hashSet "add_1" #[l_subCleanString])
                                    pure ()
                                l_spaceIndex := (JR.inc l_spaceIndex)
                                pure ()
                            pure ()
                        pure ()
                    l_forIndex := (JR.inc l_forIndex)
                    pure ()
                pure ()
            l_index := (JR.inc l_index)
            pure ()
        return l_hashSet
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            throw l_e
        else
            throw jex0
    pure JV.null


def m_numberOnly_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_subCleaningString : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.callStatic "Integer" "parseInt_1" #[l_subCleaningString])
        return (JV.bool true)
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["NumberFormatException"]) then
            let mut l_e : JV := jex1
            return (JV.bool false)
        else
            throw jex1
    pure JV.null


def m_isSpecialCharacter_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_subCleaningString : JV := (JR.arg jargs 0)
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (<- JR.call (<- JR.getField this "specialCharacters") "size_0" #[]))) then break
            if JR.truth (<- JR.eq (<- JR.call l_subCleaningString "compareTo_1" #[(<- JR.call (<- JR.getField this "specialCharacters") "get_1" #[l_index])]) (JV.int 0)) then
                return (JV.bool true)
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "!")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "@")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "POUND")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "$")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "%")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "^")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "AMPERSAND")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(<- JR.getField (<- JR.callStatic "CommonPhoneStrings" "getInstance_0" #[]) "STAR")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "(")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str ")")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "-")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "_")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "+")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "=")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "\\")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "|")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(<- JR.getField (<- JR.callStatic "AbPathData" "getInstance_0" #[]) "EXTENSION_SEP")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str ",")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "<")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str ">")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "?")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "/")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "~")])
    let _ := (<- JR.call (<- JR.getField this "specialCharacters") "add_1" #[(JV.str "`")])
    pure this

initialize JR.registerClass {
    name := "UniqueTokens",
    javaName := "org.allbinary.logic.string.tokens.UniqueTokens",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("specialCharacters", JV.null)],
    statics := #[],
    methods := #[
        ("getWhithoutDashesAndSkipNumberOnlyTokens_1", #["BasicArrayList"], false, m_getWhithoutDashesAndSkipNumberOnlyTokens_1), 
        ("numberOnly_1", #["String"], false, m_numberOnly_1), 
        ("isSpecialCharacter_1", #["String"], false, m_isSpecialCharacter_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UniqueTokens


