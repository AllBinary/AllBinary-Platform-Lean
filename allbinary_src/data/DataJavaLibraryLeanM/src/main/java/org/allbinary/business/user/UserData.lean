-- Generated Code Do Not Modify
-- package org.allbinary.business.user
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UserData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "UserData",
    javaName := "org.allbinary.business.user.UserData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MAXLEN", (JR.asI (JV.int 250))), ("NAME", (JV.str "USER_NAME")), ("USERNAME", (JV.str "CUSTOMER_USER_NAME")), ("PASSWORD", (JV.str "CUSTOMER_PASSWORD")), ("PREFIXNAME", (JV.str "CUSTOMER_PREFIX_NAME")), ("FIRSTNAME", (JV.str "CUSTOMER_FIRST_NAME")), ("LASTNAME", (JV.str "CUSTOMER_LAST_NAME")), ("MIDDLENAME", (JV.str "CUSTOMER_MIDDLE_NAME")), ("SUFFIXNAME", (JV.str "CUSTOMER_SUFFIX_NAME")), ("COMPANY", (JV.str "CUSTOMER_COMPANY")), ("POSITIONATCOMPANY", (JV.str "CUSTOMER_POSITION_AT_COMPANY")), ("MAINEMAIL", (JV.str "CUSTOMER_MAIN_EMAIL")), ("SECONDARYEMAIL", (JV.str "CUSTOMER_SECONDARY_EMAIL")), ("HOMEPHONE", (JV.str "CUSTOMER_HOME_PHONE")), ("CELLPHONE", (JV.str "CUSTOMER_CELL_PHONE")), ("WORKPHONE", (JV.str "CUSTOMER_WORK_PHONE")), ("OTHERCONTACT", (JV.str "CUSTOMER_OTHER_CONTACT")), ("ELECTRONICDEVICE", (JV.str "CUSTOMER_ELECTRONIC_DEVICE")), ("FAX", (JV.str "CUSTOMER_FAX")), ("SECRET", (JV.str "CUSTOMER_SECRET")), ("PERMISSIONS", (JV.str "CUSTOMER_PERMISSIONS")), ("CONFIGURATION", (JV.str "CUSTOMER_CONFIGURATION"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UserData


