-- Generated Code Do Not Modify
-- package org.allbinary.business.user.commerce.money.payment.gateway
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PaymentGatewayPageData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PaymentGatewayPageData" "NAME" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setStatic "PaymentGatewayPageData" "PAYMENTOPTIONS" (<- JR.concat (JV.str "PaymentOptions") (<- JR.getStatic "PaymentGatewayPageData" "EXTENSION"))
    JR.setStatic "PaymentGatewayPageData" "STARTCHECKOUT" (<- JR.concat (JV.str "StartCheckout") (<- JR.getStatic "PaymentGatewayPageData" "EXTENSION"))
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_location : JV := (JR.arg jargs 0)
    let mut l_paymentMethod : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_paymentMethodString : JV := (<- JR.concat (<- JR.getStatic "PaymentGatewayPageData" "NAME") l_paymentMethod)
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_location])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "MakePayment")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "MAKEPAYMENT" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Checkout")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "CHECKOUT" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Shipping")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "SHIPPING" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ShippingAddress")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "SHIPPINGADDRESS" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "ShippingAddressAction")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "SHIPPINGADDRESSACTION" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "BillingAddress")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "BILLINGADDRESS" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Payment")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "PAYMENT" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Authorize")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "AUTHORIZE" (<- JR.call l_stringBuffer "toString_0" #[])
    let _ := (<- JR.call l_stringBuffer "delete_2" #[(JV.int 0), (<- JR.call l_stringBuffer "length_0" #[])])
    let _ := (<- JR.call l_stringBuffer "append_1" #[l_paymentMethodString])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "PaymentFinish")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(<- JR.getStatic "PaymentGatewayPageData" "EXTENSION")])
    JR.setField this "FINISH" (<- JR.call l_stringBuffer "toString_0" #[])
    pure this

initialize JR.registerClass {
    name := "PaymentGatewayPageData",
    javaName := "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAKEPAYMENT", JV.null), ("CHECKOUT", JV.null), ("SHIPPING", JV.null), ("SHIPPINGADDRESS", JV.null), ("SHIPPINGADDRESSACTION", JV.null), ("BILLINGADDRESS", JV.null), ("PAYMENT", JV.null), ("AUTHORIZE", JV.null), ("FINISH", JV.null)],
    statics := #[("EXTENSION", (JV.str ".jsp")), ("NAME", JV.null), ("FORWARDMAKEPAYMENT", (JV.str "MakePayment.jsp")), ("PAYMENTOPTIONS", JV.null), ("STARTCHECKOUT", JV.null)],
    methods := #[
        ("jinit_2", #["String", "String"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PaymentGatewayPageData


