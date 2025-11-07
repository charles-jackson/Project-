EXP7
 
 
 
 CDCatalog.xml:
<?xml version="1.0"?>
<?xml-stylesheet type="text/xsl" href="CDCatalog.xsl"?>
<catalog>
 <cd><title>Empire Burlesque</title><artist>Bob Dylan</artist></cd>
 <cd><title>Hide your heart</title><artist>Bonnie Tyler</artist></cd>
 <cd><title>Greatest Hits</title><artist>Dolly Parton</artist></cd>
</catalog>
 
 
 
 
CDCatalog.xsl
<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:template match="/">
 <html><body>
 <h2>My CD Collection</h2>
 <table border="1">
 <tr bgcolor="#9acd32"><th>Title</th><th>Artist</th></tr>
 <xsl:for-each select="catalog/cd">
 <xsl:sort select="artist"/>
 <tr><td><xsl:value-of select="title"/></td><td><xsl:value-of select="artist"/></td></tr>
 </xsl:for-each>
 </table>
 </body></html>
 </xsl:template>
</xsl:stylesheet>