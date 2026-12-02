-- Generated Code Do Not Modify
-- package org.allbinary.logic.system.security.crypt.jcehelper
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AbBasicCrypt

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_sunJce : JV := (<- JR.new "SunJCE" #[])
        let _ := (<- JR.callStatic "Security" "addProvider_1" #[l_sunJce])
        let mut l_keySpec : JV := (<- JR.call (<- JR.callStatic "KeySpecFactory" "getInstance_0" #[]) "getInstance_2" #[(<- JR.getField this "algorithm"), (<- JR.getField this "key")])
        let mut l_keyFactory : JV := (<- JR.callStatic "SecretKeyFactory" "getInstance_1" #[(<- JR.getField this "algorithm")])
        JR.setField this "secretKey" (<- JR.call l_keyFactory "generateSecret_1" #[l_keySpec])
        JR.setField this "cipher" (<- JR.callStatic "Cipher" "getInstance_1" #[(<- JR.getField this "algorithm")])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "init Failed"), this, (<- JR.getField l_commonStrings "INIT"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_encrypt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "cipher") "init_2" #[(<- JR.getStatic "Cipher" "ENCRYPT_MODE"), (<- JR.getField this "secretKey")])
        let mut l_ivArray : JV := (<- JR.call (<- JR.getField this "secretKey") "getEncoded_0" #[])
        let mut l_encrypted : JV := (<- JR.call (<- JR.getField this "cipher") "doFinal_1" #[l_array])
        let mut l_result : JV := (<- JR.newArray "B" 1 #[(<- JR.add (<- JR.alen l_ivArray) (<- JR.alen l_encrypted))])
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "ivArray Length: ") (<- JR.alen l_ivArray)), this, (JV.str "encrypt")])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_ivArray))) then break
                JR.aset l_result l_index (JR.asB (<- JR.aget l_ivArray l_index))
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_encrypted))) then break
                JR.aset l_result (<- JR.add l_index (<- JR.alen l_ivArray)) (JR.asB (<- JR.aget l_encrypted l_index))
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        return l_result
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "Encrypt Failed"), this, (JV.str "encrypt"), l_e])
            return JV.null
        else
            throw jex2
    pure JV.null


def m_decrypt_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_array : JV := (JR.arg jargs 0)
    try
        let _ := (<- JR.call (<- JR.getField this "cipher") "init_2" #[(<- JR.getStatic "Cipher" "DECRYPT_MODE"), (<- JR.getField this "secretKey")])
        let mut l_ivArray : JV := (<- JR.newArray "B" 1 #[(JV.int 8)])
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index (JV.int 8))) then break
                JR.aset l_ivArray l_index (JR.asB (<- JR.aget l_array l_index))
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.concat (JV.str "ivArray Length: ") (<- JR.alen l_ivArray)), this, (JV.str "encrypt")])
        let mut l_result : JV := (<- JR.newArray "B" 1 #[(<- JR.sub (<- JR.alen l_array) (<- JR.alen l_ivArray))])
        if true then
            let mut l_index : JV := (JR.asI (<- JR.alen l_ivArray))
            repeat
                if !(JR.truth (<- JR.lt l_index (<- JR.alen l_array))) then break
                JR.aset l_result (<- JR.sub l_index (<- JR.alen l_ivArray)) (JR.asB (<- JR.aget l_array l_index))
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let mut l_decrypted : JV := (<- JR.call (<- JR.getField this "cipher") "doFinal_1" #[l_result])
        return l_result
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(JV.str "decrypt Failed"), this, (JV.str "decrypt"), l_e])
            return JV.null
        else
            throw jex3
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_algorithm : JV := (JR.arg jargs 0)
    let mut l_key : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        JR.setField this "algorithm" l_algorithm
        JR.setField this "key" (<- JR.call l_key "getBytes_0" #[])
        let _ := (<- JR.call this "init_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.callStatic "PreLogUtil" "putOE_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "AbCrypt(alg,key)"), l_e])
            pure ()
        else
            throw jex0
    pure this

initialize JR.registerClass {
    name := "AbBasicCrypt",
    javaName := "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt",
    super := "Object",
    interfaces := #["CryptInterface"],
    isInterface := false,
    fields := #[("cipher", JV.null), ("secretKey", JV.null), ("algorithm", JV.null), ("key", JV.null)],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("encrypt_1", #["byteArr"], false, m_encrypt_1), 
        ("decrypt_1", #["byteArr"], false, m_decrypt_1), 
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AbBasicCrypt


