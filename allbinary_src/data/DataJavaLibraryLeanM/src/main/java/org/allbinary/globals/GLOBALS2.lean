-- Generated Code Do Not Modify
-- package org.allbinary.globals
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GLOBALS2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GLOBALS2",
    javaName := "org.allbinary.globals.GLOBALS2",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("GETCURRENTLOCATION", (JV.str "Get Current Location")), ("GETCURRENTHOMELOCATION", (JV.str "Get Current Home Location")), ("GENERATEALLSTORES", (JV.str "Generate All Stores")), ("LICENSEAGREEMENT", (JV.str "License Agreement")), ("CREATEDATABASES", (JV.str "Create Databases")), ("VIEWNAME", (JV.str "VIEW_NAME")), ("SETSHIPPINGTYPE", (JV.str "Set Shipping Type")), ("VIEWSUMMARY", (JV.str "View Summary")), ("SET", (JV.str "Set")), ("SELECT", (JV.str "Select")), ("SELECTNEW", (JV.str "Select New")), ("SELECTEXISTING", (JV.str "Select Existing")), ("PROCESS", (JV.str "Process")), ("LOGINSUCCESS", (JV.str "Login Successful")), ("LOGINFAILED", (JV.str "Login Failed")), ("NONE", (JV.str "None")), ("TOP", (JV.str "Top")), ("LEFT", (JV.str "Left")), ("RIGHT", (JV.str "Right")), ("BACK", (JV.str "Back")), ("BOTTOM", (JV.str "Bottom")), ("FRONT", (JV.str "Front")), ("AUTHORIZE", (JV.str "Authorize")), ("AUTHORIZEANDEVALBODY", (JV.str "Authorize AND EVAL BODY")), ("AUTHORIZEANDEVALBODYONERROR", (JV.str "Authorize AND EVAL BODY On Error")), ("AUTHORIZEORDEREVALBODYONERROR", (JV.str "Authorize Order Eval On Error")), ("AUTHORIZEFORMEVALBODYONERROR", (JV.str "Authorize Form Eval On Error")), ("AUTHORIZEORDERANDSKIPBODY", (JV.str "Authorize Order Skip")), ("AUTHORIZEORDERANDEVALBODY", (JV.str "Authorize Order Eval")), ("EDITPRICING", (JV.str "Edit Pricing")), ("UPDATEPRICING", (JV.str "Update Pricing")), ("SETPAYMENTMETHOD", (JV.str "Set Payment Method")), ("BACKUP", (JV.str "Backup")), ("RESTORE", (JV.str "Restore")), ("SUMMARY", (JV.str "Summary")), ("DESCRIPTION", (JV.str "Description")), ("IMG", (JV.str "img")), ("HREF", (JV.str "href")), ("KEYWORD", (JV.str "keyword")), ("TYPE", (JV.str "TYPE")), ("DATA", (JV.str "DATA")), ("NUM", (JV.str "NUM")), ("PRICE", (JV.str "PRICE")), ("REGISTER", (JV.str "Register")), ("CHECKOUT", (JV.str "Checkout")), ("ADMINCOMMAND", (JV.str "AdminCommand")), ("PROCESSBODYIFNOTAUTHENTICATED", (JV.str "Not Authenticated")), ("PROCESSBODYIFAUTHENTICATED", (JV.str "Authenticated")), ("PROCESSTRANSACTION", (JV.str "Process Transaction")), ("NEWPASSWORD", (JV.str "New Password")), ("CHANGEPASSWORD", (JV.str "Change Password")), ("JDBCDRIVER", (JV.str "Jdbc Driver")), ("WEBAPPPATH", (JV.str "Webapp Path")), ("AMOUNTVALUE", (JV.str "Amount Value")), ("GETORDERIDFROMSESSION", (JV.str "Get Order Id From Session")), ("SETUPPAYMENTMETHODS", (JV.str "Setup Payment Methods")), ("CANCELSTOREFRONT", (JV.str "Cancel Store Front")), ("ADJUST", (JV.str "Adjust")), ("ISASUBSET", (JV.str "Is a Subset")), ("NOTASUBSET", (JV.str "Not a Subset")), ("GENERATE", (JV.str "Generate")), ("VIEW", (JV.str "View")), ("EDIT", (JV.str "Edit")), ("NEW", (JV.str "New")), ("SEARCH", (JV.str "Search"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GLOBALS2


