-- Generated Code Do Not Modify
-- package org.allbinary.business.context.modules.storefront
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_StoreFrontData

def jfields (this : JV) : JM JV := do
    JR.setField this "CANCEL" (JV.str "Cancel Store Front")
    JR.setField this "SELECT" (JV.str "Select Store Front")
    JR.setField this "INSTALL" (JV.str "Install Store Front")
    JR.setField this "INSTALL_COMPLETE" (JV.str "Install Store Front Complete")
    JR.setField this "NAME" (JV.str "STOREFRONT_NAME")
    JR.setField this "CURRENTHOSTNAME" (JV.str "STOREFRONT_CURRENTHOSTNAME")
    JR.setField this "CURRENTHOSTNAMEPATH" (JV.str "STOREFRONT_CURRENTHOSTNAMEPATH")
    JR.setField this "CURRENTHOMEHOSTNAME" (JV.str "STOREFRONT_CURRENTHOMEHOSTNAME")
    JR.setField this "CURRENTHOMEHOSTNAMEPATH" (JV.str "STOREFRONT_CURRENTHOMEHOSTNAMEPATH")
    JR.setField this "HOMEHOSTNAME" (JV.str "STOREFRONT_HOMEHOSTNAME")
    JR.setField this "HOMEHOSTNAMEPATH" (JV.str "STOREFRONT_HOMEHOSTNAMEPATH")
    JR.setField this "HOSTNAME" (JV.str "STOREFRONT_HOSTNAME")
    JR.setField this "HOSTNAMEPATH" (JV.str "STOREFRONT_HOSTNAMEPATH")
    JR.setField this "TESTHOMEHOSTNAME" (JV.str "STOREFRONT_TESTHOMEHOSTNAME")
    JR.setField this "TESTHOMEHOSTNAMEPATH" (JV.str "STOREFRONT_TESTHOMEHOSTNAMEPATH")
    JR.setField this "TESTHOSTNAME" (JV.str "STOREFRONT_TESTHOSTNAME")
    JR.setField this "TESTHOSTNAMEPATH" (JV.str "STOREFRONT_TESTHOSTNAMEPATH")
    JR.setField this "IMAGEPATH" (JV.str "STOREFRONT_IMAGEPATH")
    JR.setField this "STATICPATH" (JV.str "STOREFRONT_STATICPATH")
    JR.setField this "CATEGORYPATH" (JV.str "STOREFRONT_CATEGORYPATH")
    JR.setField this "INVENTORYCONTROL" (JV.str "STOREFRONT_INVENTORYCONTROL")
    JR.setField this "CONFIGURATION" (JV.str "STOREFRONT_CONFIGURATION")
    JR.setField this "SUBSTORES" (JV.str "STOREFRONT_SUBSTORES")
    JR.setField this "TAGLOCATION" (JV.str "STOREFRONT_TAGLOCATION")
    JR.setField this "PACKAGELOCATION" (JV.str "STOREFRONT_PACKAGELOCATION")
    JR.setField this "FTP" (JV.str "STOREFRONT_FTP")
    JR.setField this "FTPPATH" (JV.str "STOREFRONT_FTPPATH")
    JR.setField this "FTPUSERNAME" (JV.str "STOREFRONT_FTPUSERNAME")
    JR.setField this "FTPPASSWORD" (JV.str "STOREFRONT_FTPPASSWORD")
    JR.setField this "TESTFTP" (JV.str "STOREFRONT_TESTFTP")
    JR.setField this "TESTFTPPATH" (JV.str "STOREFRONT_TESTFTPPATH")
    JR.setField this "TESTFTPUSERNAME" (JV.str "STOREFRONT_TESTFTPUSERNAME")
    JR.setField this "TESTFTPPASSWORD" (JV.str "STOREFRONT_TESTFTPPASSWORD")
    JR.setField this "SELECTSTORENAME" (JV.str "STOREFRONT_SELECTSTORENAME")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "StoreFrontData" "instance" (<- JR.new "StoreFrontData" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "StoreFrontData" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "StoreFrontData",
    javaName := "org.allbinary.business.context.modules.storefront.StoreFrontData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("CANCEL", JV.null), ("SELECT", JV.null), ("INSTALL", JV.null), ("INSTALL_COMPLETE", JV.null), ("NAME", JV.null), ("CURRENTHOSTNAME", JV.null), ("CURRENTHOSTNAMEPATH", JV.null), ("CURRENTHOMEHOSTNAME", JV.null), ("CURRENTHOMEHOSTNAMEPATH", JV.null), ("HOMEHOSTNAME", JV.null), ("HOMEHOSTNAMEPATH", JV.null), ("HOSTNAME", JV.null), ("HOSTNAMEPATH", JV.null), ("TESTHOMEHOSTNAME", JV.null), ("TESTHOMEHOSTNAMEPATH", JV.null), ("TESTHOSTNAME", JV.null), ("TESTHOSTNAMEPATH", JV.null), ("IMAGEPATH", JV.null), ("STATICPATH", JV.null), ("CATEGORYPATH", JV.null), ("INVENTORYCONTROL", JV.null), ("CONFIGURATION", JV.null), ("SUBSTORES", JV.null), ("TAGLOCATION", JV.null), ("PACKAGELOCATION", JV.null), ("FTP", JV.null), ("FTPPATH", JV.null), ("FTPUSERNAME", JV.null), ("FTPPASSWORD", JV.null), ("TESTFTP", JV.null), ("TESTFTPPATH", JV.null), ("TESTFTPUSERNAME", JV.null), ("TESTFTPPASSWORD", JV.null), ("SELECTSTORENAME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_StoreFrontData


