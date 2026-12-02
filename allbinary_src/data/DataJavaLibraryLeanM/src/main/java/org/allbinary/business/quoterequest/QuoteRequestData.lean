-- Generated Code Do Not Modify
-- package org.allbinary.business.quoterequest
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_QuoteRequestData

def jfields (this : JV) : JM JV := do
    JR.setField this "ID" (JV.str "QUOTEREQUEST_ID")
    JR.setField this "PROJECT_INFO" (JV.str "QUOTEREQUEST_PROJECT_INFO")
    JR.setField this "CUSTOMER_COMMENTS" (JV.str "QUOTEREQUEST_CUSTOMER_COMMENTS")
    JR.setField this "BUDGET" (JV.str "QUOTEREQUEST_BUDGET")
    JR.setField this "TIMEFRAME" (JV.str "QUOTEREQUEST_TIMEFRAME")
    JR.setField this "COMMENTS" (JV.str "QUOTEREQUEST_COMMENTS")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "QuoteRequestData" "instance" (<- JR.new "QuoteRequestData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "QuoteRequestData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "QuoteRequestData",
    javaName := "org.allbinary.business.quoterequest.QuoteRequestData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ID", JV.null), ("PROJECT_INFO", JV.null), ("CUSTOMER_COMMENTS", JV.null), ("BUDGET", JV.null), ("TIMEFRAME", JV.null), ("COMMENTS", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_QuoteRequestData


