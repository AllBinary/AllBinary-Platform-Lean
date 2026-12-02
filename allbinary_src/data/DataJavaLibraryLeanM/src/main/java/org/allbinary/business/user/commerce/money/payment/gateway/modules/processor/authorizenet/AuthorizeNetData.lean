-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthorizeNetData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AuthorizeNetData",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("X_LOGIN", (JV.str "x_login")), ("X_TRAN_KEY", (JV.str "x_tran_key")), ("X_VERSION", (JV.str "x_version")), ("X_TEST_REQUEST", (JV.str "x_test_request")), ("X_RELAY_RESPONSE", (JV.str "x_relay_response")), ("X_DUPLICATE_WINDOW", (JV.str "x_duplicate_window")), ("X_FIRST_NAME", (JV.str "x_first_name")), ("X_LAST_NAME", (JV.str "x_last_name")), ("X_COMPANY", (JV.str "x_company")), ("X_ADDRESS", (JV.str "x_address")), ("X_CITY", (JV.str "x_city")), ("X_STATE", (JV.str "x_state")), ("X_ZIP", (JV.str "x_zip")), ("X_COUNTRY", (JV.str "x_country")), ("X_PHONE", (JV.str "x_phone")), ("X_FAX", (JV.str "x_fax")), ("X_CUST_ID", (JV.str "x_cust_id")), ("X_CUSTOMER_IP", (JV.str "x_customer_ip")), ("X_CUSTOMER_TAX_ID", (JV.str "x_customer_tax_id")), ("X_EMAIL_CUSTOMER", (JV.str "x_email_customer")), ("X_EMAIL", (JV.str "x_email")), ("X_EMAIL_MERCHANT", (JV.str "x_email_merchant")), ("X_INVOICE_NUM", (JV.str "x_invoice_num")), ("X_DESCRIPTION", (JV.str "x_description")), ("X_SHIP_TO_FIRST_NAME", (JV.str "x_ship_to_first_name")), ("X_SHIP_TO_LAST_NAME", (JV.str "x_ship_to_last_name")), ("X_SHIP_TO_COMPANY", (JV.str "x_ship_to_company")), ("X_SHIP_TO_ADDRESS", (JV.str "x_ship_to_address")), ("X_SHIP_TO_CITY", (JV.str "x_ship_to_city")), ("X_SHIP_TO_STATE", (JV.str "x_ship_to_state")), ("X_SHIP_TO_ZIP", (JV.str "x_ship_to_zip")), ("X_SHIP_TO_COUNTRY", (JV.str "x_ship_to_country")), ("X_AMOUNT", (JV.str "x_amount")), ("X_CURRENCY_CODE", (JV.str "x_currency_code")), ("X_METHOD", (JV.str "x_method")), ("X_TYPE", (JV.str "x_type")), ("X_RECURRING_BILLING", (JV.str "x_recurring_billing")), ("X_BANK_ABA_CODE", (JV.str "x_bank_aba_code")), ("X_BANK_ACCT_NUM", (JV.str "x_bank_acct_num")), ("X_BANK_ACCT_TYPE", (JV.str "x_bank_acct_type")), ("X_BANK_NAME", (JV.str "x_bank_name")), ("X_BANK_ACCT_NAME", (JV.str "x_bank_acct_name")), ("X_ECHECK_TYPE", (JV.str "x_echeck_type")), ("X_CARD_NUM", (JV.str "x_card_num")), ("X_EXP_DATE", (JV.str "x_exp_date")), ("X_CARD_CODE", (JV.str "x_card_code")), ("X_TRANS_ID", (JV.str "x_trans_id")), ("X_AUTH_CODE", (JV.str "x_auth_code")), ("X_PO_NUM", (JV.str "x_po_num")), ("X_TAX", (JV.str "x_tax")), ("X_TAX_EXEMPT", (JV.str "x_tax_exempt")), ("X_FREIGHT", (JV.str "x_freight")), ("X_DUTY", (JV.str "x_duty"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthorizeNetData


