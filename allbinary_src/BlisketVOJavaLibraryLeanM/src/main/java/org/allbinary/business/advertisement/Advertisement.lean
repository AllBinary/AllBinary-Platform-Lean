-- Generated Code Do Not Modify
-- package org.allbinary.business.advertisement
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Advertisement

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getArtist_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "artist")


def m_setArtist_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_artist : JV := (JR.arg jargs 0)
    JR.setField this "artist" l_artist
    pure JV.null


def m_getArtistLink_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "artistLink")


def m_setArtistLink_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_artistLink : JV := (JR.arg jargs 0)
    JR.setField this "artistLink" l_artistLink
    pure JV.null


def m_getTitle_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "title")


def m_setTitle_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_title : JV := (JR.arg jargs 0)
    JR.setField this "title" l_title
    pure JV.null


def m_getDateAdded_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "dateAdded")


def m_setDateAdded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_dateAdded : JV := (JR.arg jargs 0)
    JR.setField this "dateAdded" l_dateAdded
    pure JV.null


def m_getDirectory_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "directory")


def m_setDirectory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_directory : JV := (JR.arg jargs 0)
    JR.setField this "directory" l_directory
    pure JV.null


def m_getFramedLink_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "framedLink")


def m_setFramedLink_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_framedLink : JV := (JR.arg jargs 0)
    JR.setField this "framedLink" l_framedLink
    pure JV.null


def m_getListPrice_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "listPrice")


def m_setListPrice_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_listPrice : JV := (JR.arg jargs 0)
    JR.setField this "listPrice" l_listPrice
    pure JV.null


def m_getOurPrice_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "ourPrice")


def m_setOurPrice_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ourPrice : JV := (JR.arg jargs 0)
    JR.setField this "ourPrice" l_ourPrice
    pure JV.null


def m_getRank_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "rank"))


def m_setRank_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rank : JV := (JR.asI (JR.arg jargs 0))
    JR.setField this "rank" (JR.asI l_rank)
    pure JV.null


def m_getImage_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "image")


def m_setImage_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_image : JV := (JR.arg jargs 0)
    JR.setField this "image" l_image
    pure JV.null


def m_getProduct_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "product")


def m_setProduct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_product : JV := (JR.arg jargs 0)
    JR.setField this "product" l_product
    pure JV.null


def m_getThumbnail_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "thumbnail")


def m_setThumbnail_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_thumbnail : JV := (JR.arg jargs 0)
    JR.setField this "thumbnail" l_thumbnail
    pure JV.null


def m_getDisplayInBrowserContraintsInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "displayInBrowserContraintsInterface")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "displayInBrowserContraintsInterface" JV.null
    pure this

initialize JR.registerClass {
    name := "Advertisement",
    javaName := "org.allbinary.business.advertisement.Advertisement",
    super := "Object",
    interfaces := #["AdvertisementInterface"],
    isInterface := false,
    fields := #[("artist", JV.null), ("artistLink", JV.null), ("title", JV.null), ("dateAdded", JV.null), ("directory", JV.null), ("framedLink", JV.null), ("rank", (JV.int 0)), ("listPrice", JV.null), ("ourPrice", JV.null), ("image", JV.null), ("product", JV.null), ("thumbnail", JV.null), ("displayInBrowserContraintsInterface", JV.null)],
    statics := #[],
    methods := #[
        ("getArtist_0", #[], false, m_getArtist_0), 
        ("setArtist_1", #["String"], false, m_setArtist_1), 
        ("getArtistLink_0", #[], false, m_getArtistLink_0), 
        ("setArtistLink_1", #["String"], false, m_setArtistLink_1), 
        ("getTitle_0", #[], false, m_getTitle_0), 
        ("setTitle_1", #["String"], false, m_setTitle_1), 
        ("getDateAdded_0", #[], false, m_getDateAdded_0), 
        ("setDateAdded_1", #["String"], false, m_setDateAdded_1), 
        ("getDirectory_0", #[], false, m_getDirectory_0), 
        ("setDirectory_1", #["String"], false, m_setDirectory_1), 
        ("getFramedLink_0", #[], false, m_getFramedLink_0), 
        ("setFramedLink_1", #["String"], false, m_setFramedLink_1), 
        ("getListPrice_0", #[], false, m_getListPrice_0), 
        ("setListPrice_1", #["Money"], false, m_setListPrice_1), 
        ("getOurPrice_0", #[], false, m_getOurPrice_0), 
        ("setOurPrice_1", #["Money"], false, m_setOurPrice_1), 
        ("getRank_0", #[], false, m_getRank_0), 
        ("setRank_1", #["int"], false, m_setRank_1), 
        ("getImage_0", #[], false, m_getImage_0), 
        ("setImage_1", #["AdvertisementImageInterface"], false, m_setImage_1), 
        ("getProduct_0", #[], false, m_getProduct_0), 
        ("setProduct_1", #["AdvertisementProductInterface"], false, m_setProduct_1), 
        ("getThumbnail_0", #[], false, m_getThumbnail_0), 
        ("setThumbnail_1", #["AdvertisementThumbnailInterface"], false, m_setThumbnail_1), 
        ("getDisplayInBrowserContraintsInterface_0", #[], false, m_getDisplayInBrowserContraintsInterface_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Advertisement


