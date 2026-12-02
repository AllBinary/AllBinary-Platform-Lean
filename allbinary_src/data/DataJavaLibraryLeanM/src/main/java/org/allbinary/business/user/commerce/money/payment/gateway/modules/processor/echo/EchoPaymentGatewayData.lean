-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EchoPaymentGatewayData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "EchoPaymentGatewayData",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("TRANSACTION_TYPE", (JV.str "transaction_type")), ("MERCHANT_ECHO_ID", (JV.str "merchant_echo_id")), ("ORDER_TYPE", (JV.str "order_type")), ("MERCHANT_PIN", (JV.str "merchant_pin")), ("ISP_ECHO_ID", (JV.str "isp_echo_id")), ("ISP_PIN", (JV.str "isp_pin")), ("BILLING_IP_ADDRESS", (JV.str "billing_ip_address")), ("MERCHANT_EMAIL", (JV.str "merchant_email")), ("AUTHORIZATION", (JV.str "authorization")), ("BILLING_PREFIX", (JV.str "billing_prefix")), ("BILLING_NAME", (JV.str "billing_name")), ("BILLING_FIRST_NAME", (JV.str "billing_first_name")), ("BILLING_LAST_NAME", (JV.str "billing_last_name")), ("BILLING_COMPANY_NAME", (JV.str "billing_company_name")), ("BILLING_ADDRESS1", (JV.str "billing_address1")), ("BILLING_ADDRESS2", (JV.str "billing_address2")), ("BILLING_CITY", (JV.str "billing_city")), ("BILLING_STATE", (JV.str "billing_state")), ("BILLING_ZIP", (JV.str "billing_zip")), ("BILLING_COUNTRY", (JV.str "billing_country")), ("BILLING_PHONE", (JV.str "billing_phone")), ("BILLING_FAX", (JV.str "billing_fax")), ("BILLING_EMAIL", (JV.str "billing_email")), ("CC_NUMBER", (JV.str "cc_number")), ("CCEXP_MONTH", (JV.str "ccexp_month")), ("CCEXP_YEAR", (JV.str "ccexp_year")), ("CNP_RECURRING", (JV.str "cnp_recurring")), ("cnp_security", (JV.str "cnp_security")), ("COUNTER", (JV.str "counter")), ("DEBUG", (JV.str "debug")), ("EC_ACCOUNT", (JV.str "ec_account")), ("EC_ACCOUNT_TYPE", (JV.str "ec_account_type")), ("EC_ADDRESS1", (JV.str "ec_address1")), ("EC_ADDRESS2", (JV.str "ec_address2")), ("EC_BANK_NAME", (JV.str "ec_bank_name")), ("EC_CITY", (JV.str "ec_city")), ("EC_EMAIL", (JV.str "ec_email")), ("EC_FIRST_NAME", (JV.str "ec_first_name")), ("EC_ID_COUNTRY", (JV.str "ec_id_country")), ("EC_ID_EXP_MM", (JV.str "ec_id_exp_mm")), ("EC_ID_EXP_DD", (JV.str "ec_id_exp_dd")), ("EC_ID_EXP_YY", (JV.str "ec_id_exp_yy")), ("EC_ID_NUMBER", (JV.str "ec_id_number")), ("EC_ID_STATE", (JV.str "ec_id_state")), ("EC_ID_TYPE", (JV.str "ec_id_type")), ("EC_LAST_NAME", (JV.str "ec_last_name")), ("EC_BUSINESS_NAME", (JV.str "ec_BUSINESS_NAME")), ("EC_LICENSE_NUMBER", (JV.str "ec_LICENSE_NUMBER")), ("EC_LICENSE_STATE", (JV.str "ec_LICENSE_STATE")), ("EC_MERCHANT_REF", (JV.str "ec_MERCHANT_REF")), ("EC_NBDS_CODE", (JV.str "ec_NBDS_CODE")), ("EC_OTHER_NAME", (JV.str "ec_other_name")), ("EC_PAYEE", (JV.str "ec_payee")), ("EC_PAYMENT_TYPE", (JV.str "ec_payment_type")), ("EC_RT", (JV.str "ec_rt")), ("EC_SERIAL_NUMBER", (JV.str "ec_serial_number")), ("EC_STATE", (JV.str "ec_state")), ("EC_TRANSACTION_DT", (JV.str "ec_transaction_dt")), ("EC_ZIP", (JV.str "ec_zip")), ("GRAND_TOTAL", (JV.str "grand_total")), ("MERCHANT_TRACE_NBR", (JV.str "merchant_trace_nbr")), ("ORDER_NUMBER", (JV.str "order_number")), ("ORIGINAL_AMOUNT", (JV.str "original_amount")), ("ORIGINAL_TRANDATE_MM", (JV.str "original_trandate_mm")), ("ORIGINAL_TRANDATE_DD", (JV.str "original_trandate_dd")), ("ORIGINAL_TRANDATE_YYYY", (JV.str "original_trandate_yyyy")), ("ORIGINAL_REFERENCE", (JV.str "original_reference")), ("PRODUCT_DESCRIPTION", (JV.str "product_description")), ("PURCHASE_ORDER_NUMBER", (JV.str "purchase_order_number")), ("SALES_TAX", (JV.str "sales_tax"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EchoPaymentGatewayData


