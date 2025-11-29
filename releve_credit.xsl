<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Opérations de Crédit</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    .header { background: #27ae60; color: white; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
                    .info { display: flex; justify-content: space-between; margin-bottom: 20px; }
                    .total { font-size: 24px; font-weight: bold; color: #27ae60; }
                    table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
                    th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                    th { background-color: #27ae60; color: white; }
                    .credit { color: #27ae60; font-weight: bold; }
                    .no-operations { background: #f8f9fa; padding: 20px; text-align: center; color: #6c757d; }
                </style>
            </head>
            <body>
                <div class="header">
                    <h1>Opérations de Crédit</h1>
                    <div class="info">
                        <div>
                            <strong>RIB:</strong> <xsl:value-of select="releve/@RIB"/>
                        </div>
                        <div>
                            <strong>Période:</strong> <xsl:value-of select="releve/operations/@dateDebut"/> au <xsl:value-of select="releve/operations/@dateFin"/>
                        </div>
                    </div>
                </div>

                <xsl:choose>
                    <xsl:when test="releve/operations/operation[@type='CREDIT']">
                        <table>
                            <tr>
                                <th>Date</th>
                                <th>Description</th>
                                <th>Montant</th>
                            </tr>
                            <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                                <xsl:sort select="@date" order="ascending"/>
                                <tr>
                                    <td><xsl:value-of select="@date"/></td>
                                    <td><xsl:value-of select="@description"/></td>
                                    <td class="credit">+<xsl:value-of select="@montant"/> DH</td>
                                </tr>
                            </xsl:for-each>
                        </table>

                        <div class="total">
                            Total des crédits: <xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/> DH
                        </div>

                        <div style="margin-top: 20px;">
                            <h3>Répartition par type de crédit</h3>
                            <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                                <xsl:variable name="desc" select="@description"/>
                                <xsl:if test="not(preceding::operation[@type='CREDIT' and @description=$desc])">
                                    <div style="margin: 10px 0; padding: 10px; background: #f0f8f0; border-left: 4px solid #27ae60;">
                                        <strong><xsl:value-of select="$desc"/>:</strong>
                                        <span style="float: right;">
                                            <xsl:value-of select="sum(//operation[@type='CREDIT' and @description=$desc]/@montant)"/> DH
                                        </span>
                                    </div>
                                </xsl:if>
                            </xsl:for-each>
                        </div>
                    </xsl:when>
                    <xsl:otherwise>
                        <div class="no-operations">
                            <h2>Aucune opération de crédit trouvée</h2>
                            <p>Ce relevé ne contient aucune opération de type CRÉDIT pour la période spécifiée.</p>
                        </div>
                    </xsl:otherwise>
                </xsl:choose>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
