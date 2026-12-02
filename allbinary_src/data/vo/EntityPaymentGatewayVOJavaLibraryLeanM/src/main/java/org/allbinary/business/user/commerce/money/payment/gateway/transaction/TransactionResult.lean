-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TransactionResult

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_toString_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "result")


def m_toHashMap_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "keyValuePairs")


def m_getAllPossibleKeys_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_paymentTransactionKeysFactory : JV := (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[])
    let mut l_verisignResponseKeys : JV := (<- JR.new "BasicArrayListD" #[])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "RESULT") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "PNREF") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "RESPMSG") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AUTHCODE") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AVSADDR") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "AVSZIP") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ORIGRESULT") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "STATUS") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "FRAUDCODE") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "FRAUDMSG") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "ERRCODE") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "SCORE") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "REASON1") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "REASON2") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "REASON3") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION1") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION2") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION3") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION4") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION5") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION6") "toString_0" #[])])
    let _ := (<- JR.call l_verisignResponseKeys "add_1" #[(<- JR.call (<- JR.getField l_paymentTransactionKeysFactory "EXCEPTION7") "toString_0" #[])])
    return l_verisignResponseKeys


def m_getValues_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyVector : JV := (<- JR.call this "getAllPossibleKeys_0" #[])
    let mut l_valueVector : JV := (<- JR.new "BasicArrayListD" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_keyVector "size_0" #[]))
    if true then
        let mut l_i : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_i l_size)) then break
            let mut l_key : JV := (<- JR.call l_keyVector "get_1" #[l_i])
            if JR.truth (<- JR.call (<- JR.getField this "keyValuePairs") "containsKey_1" #[l_key]) then
                let _ := (<- JR.call l_valueVector "add_1" #[(<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[l_key])])
                pure ()
            else
                let mut l_stringUtil : JV := (<- JR.callStatic "StringUtil" "getInstance_0" #[])
                let _ := (<- JR.call l_valueVector "add_1" #[(<- JR.getField l_stringUtil "EMPTY_STRING")])
                pure ()
            l_i := (JR.inc l_i)
            pure ()
        pure ()
    return l_valueVector


def m_getPnRef_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "PNREF") "toString_0" #[])])


def m_getRespMsg_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "RESPMSG") "toString_0" #[])])


def m_getResult_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "RESULT") "toString_0" #[])])


def m_getScore_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "SCORE") "toString_0" #[])])


def m_getStatus_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "STATUS") "toString_0" #[])])


def m_getFraudCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "FRAUDCODE") "toString_0" #[])])


def m_getFraudMsg_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "FRAUDMSG") "toString_0" #[])])


def m_getOrigResult_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "ORIGRESULT") "toString_0" #[])])


def m_getAvsAddr_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "AVSADDR") "toString_0" #[])])


def m_getAvsZip_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "AVSZIP") "toString_0" #[])])


def m_getErrCode_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "ERRCODE") "toString_0" #[])])


def m_getException1_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION1") "toString_0" #[])])


def m_getException2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION2") "toString_0" #[])])


def m_getException3_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION3") "toString_0" #[])])


def m_getException4_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION4") "toString_0" #[])])


def m_getException5_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION5") "toString_0" #[])])


def m_getException6_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION6") "toString_0" #[])])


def m_getException7_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "EXCEPTION7") "toString_0" #[])])


def m_getReason1_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "REASON1") "toString_0" #[])])


def m_getReason2_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "REASON2") "toString_0" #[])])


def m_getReason3_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.call (<- JR.getField this "keyValuePairs") "get_1" #[(<- JR.call (<- JR.getField (<- JR.callStatic "PaymentTransactionKeysFactory" "getInstance_0" #[]) "REASON3") "toString_0" #[])])


def jinit_1_String (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_result : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    try
        JR.setField this "result" l_result
        let mut l_tokenizer : JV := (<- JR.new "Tokenizer" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "AMPERSAND")])
        let mut l_tokens : JV := (<- JR.call l_tokenizer "getTokensFromString_2" #[l_result, (<- JR.new "BasicArrayListD" #[])])
        let mut l_tokenizer2 : JV := (<- JR.new "Tokenizer" #[(<- JR.getField (<- JR.callStatic "CommonSeps" "getInstance_0" #[]) "EQUALS")])
        let mut l_hashtable : JV := (<- JR.call l_tokenizer2 "getTokens_1" #[l_tokens])
        let _ := (<- JR.call (<- JR.getField this "keyValuePairs") "putAll_1" #[l_hashtable])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_exceptionMessage : JV := (JV.str "TransactionResult Constructor Failed")
            let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[l_exceptionMessage, this, (<- JR.getField (<- JR.getField this "commonStrings") "CONSTRUCTOR")])
            pure ()
        else
            throw jex0
    pure this


def jinit_1_HashMap (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyValuePairs : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    l_keyValuePairs := l_keyValuePairs
    JR.setField this "result" (JV.str "Needs to have the hashmap converted to string for other constructor")
    pure this

initialize JR.registerClass {
    name := "TransactionResult",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResult",
    super := "Object",
    interfaces := #["TransactionResultInterface"],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("keyValuePairs", JV.null), ("result", JV.null)],
    statics := #[],
    methods := #[
        ("toString_0", #[], false, m_toString_0), 
        ("toHashMap_0", #[], false, m_toHashMap_0), 
        ("getAllPossibleKeys_0", #[], false, m_getAllPossibleKeys_0), 
        ("getValues_0", #[], false, m_getValues_0), 
        ("getPnRef_0", #[], false, m_getPnRef_0), 
        ("getRespMsg_0", #[], false, m_getRespMsg_0), 
        ("getResult_0", #[], false, m_getResult_0), 
        ("getScore_0", #[], false, m_getScore_0), 
        ("getStatus_0", #[], false, m_getStatus_0), 
        ("getFraudCode_0", #[], false, m_getFraudCode_0), 
        ("getFraudMsg_0", #[], false, m_getFraudMsg_0), 
        ("getOrigResult_0", #[], false, m_getOrigResult_0), 
        ("getAvsAddr_0", #[], false, m_getAvsAddr_0), 
        ("getAvsZip_0", #[], false, m_getAvsZip_0), 
        ("getErrCode_0", #[], false, m_getErrCode_0), 
        ("getException1_0", #[], false, m_getException1_0), 
        ("getException2_0", #[], false, m_getException2_0), 
        ("getException3_0", #[], false, m_getException3_0), 
        ("getException4_0", #[], false, m_getException4_0), 
        ("getException5_0", #[], false, m_getException5_0), 
        ("getException6_0", #[], false, m_getException6_0), 
        ("getException7_0", #[], false, m_getException7_0), 
        ("getReason1_0", #[], false, m_getReason1_0), 
        ("getReason2_0", #[], false, m_getReason2_0), 
        ("getReason3_0", #[], false, m_getReason3_0), 
        ("jinit_1", #["String"], false, jinit_1_String), 
        ("jinit_1", #["HashMap"], false, jinit_1_HashMap)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TransactionResult


