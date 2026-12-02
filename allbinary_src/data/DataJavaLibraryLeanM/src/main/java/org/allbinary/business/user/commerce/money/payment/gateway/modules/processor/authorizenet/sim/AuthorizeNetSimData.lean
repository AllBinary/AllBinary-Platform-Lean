-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AuthorizeNetSimData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "AuthorizeNetSimData",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim.AuthorizeNetSimData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("X_FP_HASH", (JV.str "x_fp_hash")), ("X_FP_SEQUENCE", (JV.str "x_fp_sequence")), ("X_FP_TIMESTAMP", (JV.str "x_fp_timestamp")), ("X_SHOW_FORM", (JV.str "x_show_form")), ("X_HEADER_HTML_PAYMENT_FORM", (JV.str "x_header_html_payment_form")), ("X_FOOTER_HTML_PAYMENT_FORM", (JV.str "x_footer_html_payment_form")), ("X_HEADER_HTML_RECEIPT", (JV.str "x_header_html_receipt")), ("X_FOOTER_HTML_RECEIPT", (JV.str "x_footer_html_receipt")), ("X_RECEIPT_LINK_TEXT", (JV.str "x_receipt_link_text")), ("X_RECEIPT_LINK_URL", (JV.str "x_receipt_link_url")), ("X_LOGO_URL", (JV.str "x_logo_url")), ("X_BACKGROUND_URL", (JV.str "x_background_url")), ("X_COLOR_BACKGROUND", (JV.str "x_color_background")), ("X_COLOR_LINK", (JV.str "x_color_link")), ("X_COLOR_TEXT", (JV.str "x_color_text")), ("X_RELAY_URL", (JV.str "x_relay_url"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AuthorizeNetSimData


