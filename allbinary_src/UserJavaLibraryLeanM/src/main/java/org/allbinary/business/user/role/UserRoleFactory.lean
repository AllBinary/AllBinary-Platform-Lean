-- Generated Code Do Not Modify
-- package org.allbinary.business.user.role
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserRoleFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "basicUserRoleFactory" (<- JR.callStatic "BasicUserRoleFactory" "getInstance_0" #[])
    JR.setField this "INSTALLER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "INSTALLER"), JV.null])
    JR.setField this "ADMINISTRATOR" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "ADMINISTRATOR"), (<- JR.new "AdminUserFactory" #[])])
    JR.setField this "CUSTOMER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "CUSTOMER"), (<- JR.new "UserFactory" #[])])
    JR.setField this "SUBSCRIBERCUSTOMER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "SUBSCRIBERCUSTOMER"), (<- JR.new "SubscriberUserFactory" #[])])
    JR.setField this "WHOLESALECUSTOMER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "WHOLESALECUSTOMER"), (<- JR.new "WholesaleUserFactory" #[])])
    JR.setField this "STOREMANAGER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "STOREMANAGER"), (<- JR.new "StoreAdminUserFactory" #[])])
    JR.setField this "PRODUCTMANAGER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "PRODUCTMANAGER"), (<- JR.new "ProductStoreAdminUserFactory" #[])])
    JR.setField this "CUSTOMERMANAGER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "CUSTOMERMANAGER"), (<- JR.new "CustomerStoreAdminUserFactory" #[])])
    JR.setField this "PAYMENTMANAGER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "PAYMENTMANAGER"), (<- JR.new "PaymentStoreAdminUserFactory" #[])])
    JR.setField this "ORDERMANAGER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "ORDERMANAGER"), (<- JR.new "OrderStoreAdminUserFactory" #[])])
    JR.setField this "WEBMANAGER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "WEBMANAGER"), (<- JR.new "WebStoreAdminUserFactory" #[])])
    JR.setField this "REVIEWER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "REVIEWER"), (<- JR.new "ReviewOrderStoreAdminUserFactory" #[])])
    JR.setField this "SHIPPING" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "SHIPPING"), (<- JR.new "ShipOrderStoreAdminUserFactory" #[])])
    JR.setField this "ADJUSTER" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "ADJUSTER"), (<- JR.new "AdjustOrderStoreAdminUserFactory" #[])])
    JR.setField this "WORKFLOWEDITOR" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "WORKFLOWEDITOR"), (<- JR.new "WorkflowEditorWebStoreAdminUserFactory" #[])])
    JR.setField this "WIZARD" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "WIZARD"), (<- JR.new "WizardWebStoreAdminUserFactory" #[])])
    JR.setField this "VIEWEDITOR" (<- JR.new "UserRoleB" #[(<- JR.getField (<- JR.getField this "basicUserRoleFactory") "VIEWEDITOR"), (<- JR.new "ViewEditorWebStoreAdminUserFactory" #[])])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "UserRoleFactory" "instance" (<- JR.new "UserRoleFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "UserRoleFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserRoleFactory",
    javaName := "org.allbinary.business.user.role.UserRoleFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("basicUserRoleFactory", JV.null), ("INSTALLER", JV.null), ("ADMINISTRATOR", JV.null), ("CUSTOMER", JV.null), ("SUBSCRIBERCUSTOMER", JV.null), ("WHOLESALECUSTOMER", JV.null), ("STOREMANAGER", JV.null), ("PRODUCTMANAGER", JV.null), ("CUSTOMERMANAGER", JV.null), ("PAYMENTMANAGER", JV.null), ("ORDERMANAGER", JV.null), ("WEBMANAGER", JV.null), ("REVIEWER", JV.null), ("SHIPPING", JV.null), ("ADJUSTER", JV.null), ("WORKFLOWEDITOR", JV.null), ("WIZARD", JV.null), ("VIEWEDITOR", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserRoleFactory


