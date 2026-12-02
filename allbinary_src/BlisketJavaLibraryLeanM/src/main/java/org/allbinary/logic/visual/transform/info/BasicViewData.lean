-- Generated Code Do Not Modify
-- package org.allbinary.logic.visual.transform.info
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_BasicViewData

def jfields (this : JV) : JM JV := do
    JR.setField this "GENERICDIR" (JV.str "generic/")
    JR.setField this "USERDIR" (<- JR.concat (<- JR.getField this "GENERICDIR") (JV.str "user/"))
    JR.setField this "ADDRESSDIR" (<- JR.concat (<- JR.getField this "USERDIR") (JV.str "address/"))
    JR.setField this "BILLINGADDRESSDIR" (<- JR.concat (<- JR.getField this "ADDRESSDIR") (JV.str "billing/"))
    JR.setField this "SHIPPINGADDRESSDIR" (<- JR.concat (<- JR.getField this "ADDRESSDIR") (JV.str "shipping/"))
    JR.setField this "COMMERCEDIR" (<- JR.concat (<- JR.getField this "USERDIR") (JV.str "commerce/"))
    JR.setField this "INVENTORYDIR" (<- JR.concat (<- JR.getField this "COMMERCEDIR") (JV.str "inventory/"))
    JR.setField this "BASKETDIR" (<- JR.concat (<- JR.getField this "INVENTORYDIR") (JV.str "basket/"))
    JR.setField this "ITEMDIR" (<- JR.concat (<- JR.getField this "INVENTORYDIR") (JV.str "item/"))
    JR.setField this "MONEYDIR" (<- JR.concat (<- JR.getField this "COMMERCEDIR") (JV.str "money/"))
    JR.setField this "SHIPPINGDIR" (<- JR.concat (<- JR.getField this "COMMERCEDIR") (JV.str "shipping/"))
    JR.setField this "ORDERDIR" (<- JR.concat (<- JR.getField this "INVENTORYDIR") (JV.str "order/"))
    JR.setField this "ORDEREMAILDIR" (<- JR.concat (<- JR.getField this "ORDERDIR") (JV.str "email/"))
    JR.setField this "ORDERHISTORYDIR" (<- JR.concat (<- JR.getField this "ORDERDIR") (JV.str "history/"))
    JR.setField this "ORDERREVIEWDIR" (<- JR.concat (<- JR.getField this "ORDERDIR") (JV.str "review/"))
    JR.setField this "PAYMENTDIR" (<- JR.concat (<- JR.getField this "MONEYDIR") (JV.str "payment/"))
    JR.setField this "GENERATIONDIR" (<- JR.concat (<- JR.getField this "GENERICDIR") (JV.str "generation/"))
    JR.setField this "PRODUCTSDIR" (<- JR.concat (<- JR.getField this "GENERICDIR") (JV.str "products/"))
    JR.setField this "IGNOREXMLXSL" (<- JR.concat (<- JR.getField this "GENERICDIR") (JV.str "ignoreXmlView.xsl"))
    JR.setField this "REVIEWORDERVIEWXSL" (<- JR.concat (<- JR.getField this "ORDERREVIEWDIR") (JV.str "reviewOrderView.xsl"))
    JR.setField this "ORDERVIEWXSL" (<- JR.getField this "REVIEWORDERVIEWXSL")
    JR.setField this "INVENTORYXSL" (<- JR.concat (<- JR.getField this "INVENTORYDIR") (JV.str "inventory.xsl"))
    JR.setField this "BASKETXSL" (<- JR.concat (<- JR.getField this "BASKETDIR") (JV.str "basket.xsl"))
    JR.setField this "CHECKOUTBASKETXSL" (<- JR.concat (<- JR.getField this "BASKETDIR") (JV.str "staticBasket.xsl"))
    JR.setField this "MINIBASKETXSL" (<- JR.concat (<- JR.getField this "BASKETDIR") (JV.str "miniBasket.xsl"))
    JR.setField this "BILLINGADDRESSCHANGEFORMXSL" (<- JR.concat (<- JR.getField this "BILLINGADDRESSDIR") (JV.str "billingAddressChangeForm.xsl"))
    JR.setField this "BILLINGADDRESSINPUTFORMXSL" (<- JR.concat (<- JR.getField this "BILLINGADDRESSDIR") (JV.str "billingAddressInputForm.xsl"))
    JR.setField this "BILLINGADDRESSVIEWXSL" (<- JR.concat (<- JR.getField this "BILLINGADDRESSDIR") (JV.str "billingAddressView.xsl"))
    JR.setField this "SHIPPINGADDRESSCHANGEFORMXSL" (<- JR.concat (<- JR.getField this "SHIPPINGADDRESSDIR") (JV.str "shippingAddressChangeForm.xsl"))
    JR.setField this "SHIPPINGADDRESSINPUTFORMXSL" (<- JR.concat (<- JR.getField this "SHIPPINGADDRESSDIR") (JV.str "shippingAddressInputForm.xsl"))
    JR.setField this "SHIPPINGADDRESSVIEWXSL" (<- JR.concat (<- JR.getField this "SHIPPINGADDRESSDIR") (JV.str "shippingAddressView.xsl"))
    JR.setField this "NEWTAXADDRESSXSL" (<- JR.concat (<- JR.getField this "SHIPPINGADDRESSDIR") (JV.str "newTaxAddressView.xsl"))
    JR.setField this "EDITTAXADDRESSXSL" (<- JR.concat (<- JR.getField this "SHIPPINGADDRESSDIR") (JV.str "editTaxAddressView.xsl"))
    JR.setField this "SHIPPINGMETHODSXSL" (<- JR.concat (<- JR.getField this "SHIPPINGDIR") (JV.str "shippingMethods.xsl"))
    JR.setField this "ORDERCUSTOMEREMAILVIEWXSL" (<- JR.concat (<- JR.getField this "ORDEREMAILDIR") (JV.str "orderCustomerEmailView.xsl"))
    JR.setField this "ORDERMANAGEREMAILVIEWXSL" (<- JR.concat (<- JR.getField this "ORDEREMAILDIR") (JV.str "orderManagerEmailView.xsl"))
    JR.setField this "EDITCUSTOMERXSL" (<- JR.concat (<- JR.getField this "USERDIR") (JV.str "editCustomerInputForm.xsl"))
    JR.setField this "ORDERHISTORYXSL" (<- JR.concat (<- JR.getField this "ORDERHISTORYDIR") (JV.str "orderHistory.xsl"))
    JR.setField this "PAYMENTVIEWXSL" (<- JR.concat (<- JR.getField this "PAYMENTDIR") (JV.str "paymentView.xsl"))
    JR.setField this "SUMMARYXSL" (<- JR.concat (<- JR.getField this "ITEMDIR") (JV.str "summary/summary.xsl"))
    JR.setField this "PAYMENTGATEWAYOPTIONSXSL" (<- JR.concat (<- JR.getField this "PAYMENTDIR") (JV.str "paymentGatewayOptions.xsl"))
    JR.setField this "MAKEPAYMENTVIEWXSL" (<- JR.concat (<- JR.concat (<- JR.getField this "PAYMENTDIR") (JV.str "invoice/")) (JV.str "makePayment.xsl"))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "BasicViewData" "instance" (<- JR.new "BasicViewData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "BasicViewData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "BasicViewData",
    javaName := "org.allbinary.logic.visual.transform.info.BasicViewData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("GENERICDIR", JV.null), ("USERDIR", JV.null), ("ADDRESSDIR", JV.null), ("BILLINGADDRESSDIR", JV.null), ("SHIPPINGADDRESSDIR", JV.null), ("COMMERCEDIR", JV.null), ("INVENTORYDIR", JV.null), ("BASKETDIR", JV.null), ("ITEMDIR", JV.null), ("MONEYDIR", JV.null), ("SHIPPINGDIR", JV.null), ("ORDERDIR", JV.null), ("ORDEREMAILDIR", JV.null), ("ORDERHISTORYDIR", JV.null), ("ORDERREVIEWDIR", JV.null), ("PAYMENTDIR", JV.null), ("GENERATIONDIR", JV.null), ("PRODUCTSDIR", JV.null), ("IGNOREXMLXSL", JV.null), ("REVIEWORDERVIEWXSL", JV.null), ("ORDERVIEWXSL", JV.null), ("INVENTORYXSL", JV.null), ("BASKETXSL", JV.null), ("CHECKOUTBASKETXSL", JV.null), ("MINIBASKETXSL", JV.null), ("BILLINGADDRESSCHANGEFORMXSL", JV.null), ("BILLINGADDRESSINPUTFORMXSL", JV.null), ("BILLINGADDRESSVIEWXSL", JV.null), ("SHIPPINGADDRESSCHANGEFORMXSL", JV.null), ("SHIPPINGADDRESSINPUTFORMXSL", JV.null), ("SHIPPINGADDRESSVIEWXSL", JV.null), ("NEWTAXADDRESSXSL", JV.null), ("EDITTAXADDRESSXSL", JV.null), ("SHIPPINGMETHODSXSL", JV.null), ("ORDERCUSTOMEREMAILVIEWXSL", JV.null), ("ORDERMANAGEREMAILVIEWXSL", JV.null), ("EDITCUSTOMERXSL", JV.null), ("ORDERHISTORYXSL", JV.null), ("PAYMENTVIEWXSL", JV.null), ("SUMMARYXSL", JV.null), ("PAYMENTGATEWAYOPTIONSXSL", JV.null), ("MAKEPAYMENTVIEWXSL", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_BasicViewData


