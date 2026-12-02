-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.transaction
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentTransactionKeysFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "TRXTYPE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "TRXTYPE")])
    JR.setField this "TENDER" (<- JR.new "PaymentTransactionKeys" #[(JV.str "TENDER")])
    JR.setField this "ACCT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ACCT")])
    JR.setField this "EXPDATE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXPDATE")])
    JR.setField this "AMT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "AMT")])
    JR.setField this "AUTHCODE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "AUTHCODE")])
    JR.setField this "MICR" (<- JR.new "PaymentTransactionKeys" #[(JV.str "MICR")])
    JR.setField this "CHECKNUM" (<- JR.new "PaymentTransactionKeys" #[(JV.str "CHECKNUM")])
    JR.setField this "NAME" (<- JR.new "PaymentTransactionKeys" #[(JV.str "NAME")])
    JR.setField this "STREET" (<- JR.new "PaymentTransactionKeys" #[(JV.str "STREET")])
    JR.setField this "CITY" (<- JR.new "PaymentTransactionKeys" #[(JV.str "CITY")])
    JR.setField this "STATE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "STATE")])
    JR.setField this "ZIP" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ZIP")])
    JR.setField this "DL" (<- JR.new "PaymentTransactionKeys" #[(JV.str "DL")])
    JR.setField this "EMAIL" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EMAIL")])
    JR.setField this "COMMENT1" (<- JR.new "PaymentTransactionKeys" #[(JV.str "COMMENT1")])
    JR.setField this "COMMENT2" (<- JR.new "PaymentTransactionKeys" #[(JV.str "COMMENT2")])
    JR.setField this "ORIGID" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ORIGID")])
    JR.setField this "PONUM" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PONUM")])
    JR.setField this "DESC" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PaymentTransactionDESC")])
    JR.setField this "DESC1TO4" (<- JR.new "PaymentTransactionKeys" #[(JV.str "DESC1TO4")])
    JR.setField this "INVNUM" (<- JR.new "PaymentTransactionKeys" #[(JV.str "INVNUM")])
    JR.setField this "SHIPTOZIP" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPTOZIP")])
    JR.setField this "SWIPE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SWIPE")])
    JR.setField this "TAXAMT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "TAXAMT")])
    JR.setField this "COMMCARD" (<- JR.new "PaymentTransactionKeys" #[(JV.str "COMMCARD")])
    JR.setField this "DUTYAMT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "DUTYAMT")])
    JR.setField this "FRIEGHTAMT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "FRIEGHTAMT")])
    JR.setField this "ORDERDATE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ORDERDATE")])
    JR.setField this "TAXEXEMPT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "TAXEXEMPT")])
    JR.setField this "COUNTRYCODE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "COUNTRYCODE")])
    JR.setField this "CUSTCODE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "CUSTCODE")])
    JR.setField this "CVV2" (<- JR.new "PaymentTransactionKeys" #[(JV.str "CVV2")])
    JR.setField this "ABA" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ABA")])
    JR.setField this "ACCTTYPE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ACCTTYPE")])
    JR.setField this "DISCOUNT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "DISCOUNT")])
    JR.setField this "FIRSTNAME" (<- JR.new "PaymentTransactionKeys" #[(JV.str "FIRSTNAME")])
    JR.setField this "LASTNAME" (<- JR.new "PaymentTransactionKeys" #[(JV.str "LASNAME")])
    JR.setField this "SHIPFROMZIP" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPFROMZIP")])
    JR.setField this "PRENOTE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PRENOTE")])
    JR.setField this "CHKTYPE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "CHKTYPE")])
    JR.setField this "DOB" (<- JR.new "PaymentTransactionKeys" #[(JV.str "DOB")])
    JR.setField this "PHONENUM" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PHONENUM")])
    JR.setField this "SS" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SS")])
    JR.setField this "COMPANYNAME" (<- JR.new "PaymentTransactionKeys" #[(JV.str "COMPANYNAME")])
    JR.setField this "COUNTRY" (<- JR.new "PaymentTransactionKeys" #[(JV.str "COUNTRY")])
    JR.setField this "FREIGHTAMT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "FREIGHTAMT")])
    JR.setField this "SHIPTOCITY" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPTOCITY")])
    JR.setField this "SHIPTOFIRSTNAME" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPTOFIRSTNAME")])
    JR.setField this "SHIPTOLASTNAME" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPTOLASTNAME")])
    JR.setField this "SHIPTOSTATE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPTOSTATE")])
    JR.setField this "SHIPTOSTREET" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SHIPTOSTREET")])
    JR.setField this "SPECIAL1" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SPECIAL1")])
    JR.setField this "SPECIAL2" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SPECIAL2")])
    JR.setField this "SPECIAL3" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SPECIAL3")])
    JR.setField this "PARTNER" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PARTNER")])
    JR.setField this "VENDOR" (<- JR.new "PaymentTransactionKeys" #[(JV.str "VENDOR")])
    JR.setField this "USER" (<- JR.new "PaymentTransactionKeys" #[(JV.str "USER")])
    JR.setField this "PWD" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PWD")])
    JR.setField this "CHKNUM" (<- JR.new "PaymentTransactionKeys" #[(JV.str "CHKNUM")])
    JR.setField this "AVSADDR" (<- JR.new "PaymentTransactionKeys" #[(JV.str "AVSADDR")])
    JR.setField this "AVSZIP" (<- JR.new "PaymentTransactionKeys" #[(JV.str "AVSZIP")])
    JR.setField this "PNREF" (<- JR.new "PaymentTransactionKeys" #[(JV.str "PNREF")])
    JR.setField this "RESPMSG" (<- JR.new "PaymentTransactionKeys" #[(JV.str "RESPMSG")])
    JR.setField this "RESULT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "RESULT")])
    JR.setField this "ORIGRESULT" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ORIGRESULT")])
    JR.setField this "STATUS" (<- JR.new "PaymentTransactionKeys" #[(JV.str "STATUS")])
    JR.setField this "FRAUDCODE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "FRAUDCODE")])
    JR.setField this "FRAUDMSG" (<- JR.new "PaymentTransactionKeys" #[(JV.str "FRAUDMSG")])
    JR.setField this "ERRCODE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "ERRCODE")])
    JR.setField this "SCORE" (<- JR.new "PaymentTransactionKeys" #[(JV.str "SCORE")])
    JR.setField this "REASON1" (<- JR.new "PaymentTransactionKeys" #[(JV.str "REASON1")])
    JR.setField this "REASON2" (<- JR.new "PaymentTransactionKeys" #[(JV.str "REASON2")])
    JR.setField this "REASON3" (<- JR.new "PaymentTransactionKeys" #[(JV.str "REASON3")])
    JR.setField this "EXCEPTION1" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION1")])
    JR.setField this "EXCEPTION2" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION2")])
    JR.setField this "EXCEPTION3" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION3")])
    JR.setField this "EXCEPTION4" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION4")])
    JR.setField this "EXCEPTION5" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION5")])
    JR.setField this "EXCEPTION6" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION6")])
    JR.setField this "EXCEPTION7" (<- JR.new "PaymentTransactionKeys" #[(JV.str "EXCEPTION7")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentTransactionKeysFactory" "instance" (<- JR.new "PaymentTransactionKeysFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PaymentTransactionKeysFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PaymentTransactionKeysFactory",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("TRXTYPE", JV.null), ("TENDER", JV.null), ("ACCT", JV.null), ("EXPDATE", JV.null), ("AMT", JV.null), ("AUTHCODE", JV.null), ("MICR", JV.null), ("CHECKNUM", JV.null), ("NAME", JV.null), ("STREET", JV.null), ("CITY", JV.null), ("STATE", JV.null), ("ZIP", JV.null), ("DL", JV.null), ("EMAIL", JV.null), ("COMMENT1", JV.null), ("COMMENT2", JV.null), ("ORIGID", JV.null), ("PONUM", JV.null), ("DESC", JV.null), ("DESC1TO4", JV.null), ("INVNUM", JV.null), ("SHIPTOZIP", JV.null), ("SWIPE", JV.null), ("TAXAMT", JV.null), ("COMMCARD", JV.null), ("DUTYAMT", JV.null), ("FRIEGHTAMT", JV.null), ("ORDERDATE", JV.null), ("TAXEXEMPT", JV.null), ("COUNTRYCODE", JV.null), ("CUSTCODE", JV.null), ("CVV2", JV.null), ("ABA", JV.null), ("ACCTTYPE", JV.null), ("DISCOUNT", JV.null), ("FIRSTNAME", JV.null), ("LASTNAME", JV.null), ("SHIPFROMZIP", JV.null), ("PRENOTE", JV.null), ("CHKTYPE", JV.null), ("DOB", JV.null), ("PHONENUM", JV.null), ("SS", JV.null), ("COMPANYNAME", JV.null), ("COUNTRY", JV.null), ("FREIGHTAMT", JV.null), ("SHIPTOCITY", JV.null), ("SHIPTOFIRSTNAME", JV.null), ("SHIPTOLASTNAME", JV.null), ("SHIPTOSTATE", JV.null), ("SHIPTOSTREET", JV.null), ("SPECIAL1", JV.null), ("SPECIAL2", JV.null), ("SPECIAL3", JV.null), ("PARTNER", JV.null), ("VENDOR", JV.null), ("USER", JV.null), ("PWD", JV.null), ("CHKNUM", JV.null), ("AVSADDR", JV.null), ("AVSZIP", JV.null), ("PNREF", JV.null), ("RESPMSG", JV.null), ("RESULT", JV.null), ("ORIGRESULT", JV.null), ("STATUS", JV.null), ("FRAUDCODE", JV.null), ("FRAUDMSG", JV.null), ("ERRCODE", JV.null), ("SCORE", JV.null), ("REASON1", JV.null), ("REASON2", JV.null), ("REASON3", JV.null), ("EXCEPTION1", JV.null), ("EXCEPTION2", JV.null), ("EXCEPTION3", JV.null), ("EXCEPTION4", JV.null), ("EXCEPTION5", JV.null), ("EXCEPTION6", JV.null), ("EXCEPTION7", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentTransactionKeysFactory


