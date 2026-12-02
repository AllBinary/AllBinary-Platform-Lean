-- Generated Code Do Not Modify
-- package org.allbinary.business.installer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_InitializerData

def jfields (this : JV) : JM JV := do
    JR.setField this "DBUSER" (JV.str "DBUSER")
    JR.setField this "DBPASSWORD" (JV.str "DBPASSWORD")
    JR.setField this "ADMINJDBCDRIVER" (JV.str "ADMIN_JDBCDRIVER")
    JR.setField this "ADMINSCHEMA" (JV.str "ADMINSCHEMA")
    JR.setField this "ADMINSERVER" (JV.str "ADMINSERVER")
    JR.setField this "ADMINPORT" (JV.str "ADMINPORT")
    JR.setField this "CUSTOMERJDBCDRIVER" (JV.str "CUSTOMER_JDBCDRIVER")
    JR.setField this "CUSTOMERNAME" (JV.str "CUSTOMERNAME")
    JR.setField this "CUSTOMERUSERNAME" (JV.str "CUSTOMERUSERNAME")
    JR.setField this "CUSTOMERPASSWORD" (JV.str "CUSTOMERPASSWORD")
    JR.setField this "CUSTOMERSCHEMA" (JV.str "CUSTOMERSCHEMA")
    JR.setField this "CUSTOMERSERVER" (JV.str "CUSTOMERSERVER")
    JR.setField this "CUSTOMERPORT" (JV.str "CUSTOMERPORT")
    JR.setField this "HISTORYJDBCDRIVER" (JV.str "HISTORY_JDBCDRIVER")
    JR.setField this "HISTORYNAME" (JV.str "HISTORYNAME")
    JR.setField this "HISTORYUSERNAME" (JV.str "HISTORYUSERNAME")
    JR.setField this "HISTORYPASSWORD" (JV.str "HISTORYPASSWORD")
    JR.setField this "HISTORYSCHEMA" (JV.str "HISTORYSCHEMA")
    JR.setField this "HISTORYSERVER" (JV.str "HISTORYSERVER")
    JR.setField this "HISTORYPORT" (JV.str "HISTORYPORT")
    JR.setField this "LOGJDBCDRIVER" (JV.str "LOG_JDBCDRIVER")
    JR.setField this "LOGNAME" (JV.str "LOGNAME")
    JR.setField this "LOGUSERNAME" (JV.str "LOGUSERNAME")
    JR.setField this "LOGPASSWORD" (JV.str "LOGPASSWORD")
    JR.setField this "LOGSCHEMA" (JV.str "LOGSCHEMA")
    JR.setField this "LOGSERVER" (JV.str "LOGSERVER")
    JR.setField this "LOGPORT" (JV.str "LOGPORT")
    JR.setField this "INVENTORYJDBCDRIVER" (JV.str "INVENTORY_JDBCDRIVER")
    JR.setField this "INVENTORYNAME" (JV.str "INVENTORYNAME")
    JR.setField this "INVENTORYUSERNAME" (JV.str "INVENTORYUSERNAME")
    JR.setField this "INVENTORYPASSWORD" (JV.str "INVENTORYPASSWORD")
    JR.setField this "INVENTORYSCHEMA" (JV.str "INVENTORYSCHEMA")
    JR.setField this "INVENTORYSERVER" (JV.str "INVENTORYSERVER")
    JR.setField this "INVENTORYPORT" (JV.str "INVENTORYPORT")
    JR.setField this "STATICPAGESJDBCDRIVER" (JV.str "STATICPAGES_JDBCDRIVER")
    JR.setField this "STATICPAGESNAME" (JV.str "STATICPAGESNAME")
    JR.setField this "STATICPAGESUSERNAME" (JV.str "STATICPAGESUSERNAME")
    JR.setField this "STATICPAGESPASSWORD" (JV.str "STATICPAGESPASSWORD")
    JR.setField this "STATICPAGESSCHEMA" (JV.str "STATICPAGESSCHEMA")
    JR.setField this "STATICPAGESSERVER" (JV.str "STATICPAGESSERVER")
    JR.setField this "STATICPAGESPORT" (JV.str "STATICPAGESPORT")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "InitializerData" "instance" (<- JR.new "InitializerData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "InitializerData" "instance")


def m_getJdbcDriverSolutionInfo_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuffer : JV := (<- JR.new "StringMaker" #[])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "1. A JDBC driver you specified is not in your classpath.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "2. The JDBC driver you specified does not exit.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution: Get a JDBC driver. <br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "3. The JDBC driver you specified is not valid.<br/>")])
    let _ := (<- JR.call l_stringBuffer "append_1" #[(JV.str "Solution: Use a valid JDBC driver.<p/>")])
    return (<- JR.call l_stringBuffer "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "InitializerData",
    javaName := "org.allbinary.business.installer.InitializerData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("DBUSER", JV.null), ("DBPASSWORD", JV.null), ("ADMINJDBCDRIVER", JV.null), ("ADMINSCHEMA", JV.null), ("ADMINSERVER", JV.null), ("ADMINPORT", JV.null), ("CUSTOMERJDBCDRIVER", JV.null), ("CUSTOMERNAME", JV.null), ("CUSTOMERUSERNAME", JV.null), ("CUSTOMERPASSWORD", JV.null), ("CUSTOMERSCHEMA", JV.null), ("CUSTOMERSERVER", JV.null), ("CUSTOMERPORT", JV.null), ("HISTORYJDBCDRIVER", JV.null), ("HISTORYNAME", JV.null), ("HISTORYUSERNAME", JV.null), ("HISTORYPASSWORD", JV.null), ("HISTORYSCHEMA", JV.null), ("HISTORYSERVER", JV.null), ("HISTORYPORT", JV.null), ("LOGJDBCDRIVER", JV.null), ("LOGNAME", JV.null), ("LOGUSERNAME", JV.null), ("LOGPASSWORD", JV.null), ("LOGSCHEMA", JV.null), ("LOGSERVER", JV.null), ("LOGPORT", JV.null), ("INVENTORYJDBCDRIVER", JV.null), ("INVENTORYNAME", JV.null), ("INVENTORYUSERNAME", JV.null), ("INVENTORYPASSWORD", JV.null), ("INVENTORYSCHEMA", JV.null), ("INVENTORYSERVER", JV.null), ("INVENTORYPORT", JV.null), ("STATICPAGESJDBCDRIVER", JV.null), ("STATICPAGESNAME", JV.null), ("STATICPAGESUSERNAME", JV.null), ("STATICPAGESPASSWORD", JV.null), ("STATICPAGESSCHEMA", JV.null), ("STATICPAGESSERVER", JV.null), ("STATICPAGESPORT", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getJdbcDriverSolutionInfo_0", #[], false, m_getJdbcDriverSolutionInfo_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_InitializerData


