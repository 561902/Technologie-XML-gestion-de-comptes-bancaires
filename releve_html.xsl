<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé Bancaire</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    .header { background: #f0f0f0; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
                    .info { display: flex; justify-content: space-between; margin-bottom: 20px; }
                    .solde { font-size: 24px; font-weight: bold; color: #2c3e50; }
                    table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
                    th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                    th { background-color: #3498db; color: white; }
                    .credit { color: green; }
                    .debit { color: red; }
                    .totals { background: #ecf0f1; padding: 15px; border-radius: 5px; }
                    .total-row { display: flex; justify-content: space-between; margin: 10px 0; }
                </style>
            </head>
            <body>
                <div class="header">
                    <h1>Relevé Bancaire</h1>
                    <div class="info">
                        <div>
                            <strong>RIB:</strong> <xsl:value-of select="releve/@RIB"/>
                        </div>
                        <div>
                            <strong>Date du relevé:</strong> <xsl:value-of select="releve/dateReleve"/>
                        </div>
                    </div>
                    <div class="solde">
                        Solde: <xsl:value-of select="releve/solde"/> DH
                    </div>
                </div>

                <h2>Opérations du <xsl:value-of select="releve/operations/@dateDebut"/> au <xsl:value-of select="releve/operations/@dateFin"/></h2>
                
                <table>
                    <tr>
                        <th>Date</th>
                        <th>Type</th>
                        <th>Description</th>
                        <th>Montant</th>
                    </tr>
                    <xsl:for-each select="releve/operations/operation">
                        <tr>
                            <td><xsl:value-of select="@date"/></td>
                            <td>
                                <xsl:if test="@type='CREDIT'">
                                    <span class="credit">CRÉDIT</span>
                                </xsl:if>
                                <xsl:if test="@type='DEBIT'">
                                    <span class="debit">DÉBIT</span>
                                </xsl:if>
                            </td>
                            <td><xsl:value-of select="@description"/></td>
                            <td>
                                <xsl:if test="@type='CREDIT'">
                                    <span class="credit">+<xsl:value-of select="@montant"/> DH</span>
                                </xsl:if>
                                <xsl:if test="@type='DEBIT'">
                                    <span class="debit">-<xsl:value-of select="@montant"/> DH</span>
                                </xsl:if>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>

                <div class="totals">
                    <h3>Récapitulatif</h3>
                    <div class="total-row">
                        <strong>Total des opérations de CRÉDIT:</strong>
                        <span class="credit">
                            <xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/> DH
                        </span>
                    </div>
                    <div class="total-row">
                        <strong>Total des opérations de DÉBIT:</strong>
                        <span class="debit">
                            <xsl:value-of select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/> DH
                        </span>
                    </div>
                    <div class="total-row">
                        <strong>Solde des opérations:</strong>
                        <span>
                            <xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant) - sum(releve/operations/operation[@type='DEBIT']/@montant)"/> DH
                        </span>
                    </div>
                </div>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
