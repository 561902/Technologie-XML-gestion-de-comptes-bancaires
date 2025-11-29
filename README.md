# Projet XML - Gestion des Relevés Bancaires

## 📁 Fichiers

- `arbre_xml.html` - Structure graphique de l'arbre XML
- `releve.dtd` - DTD pour validation
- `releve.xml` - Document XML valide par DTD
- `releve.xsd` - Schéma XML pour validation
- `releve_valide.xml` - Document XML valide par XSD
- `releve_html.xsl` - Feuille XSL (HTML complet avec totaux)
- `releve_credit.xsl` - Feuille XSL (opérations CREDIT uniquement)

## 🎯 Objectifs réalisés

✅ **1. Structure graphique de l'arbre XML** - Représentation visuelle complète  
✅ **2. DTD** - Définition de structure avec validation  
✅ **3. Schéma XML** - Types complexes et contraintes  
✅ **4. XSL HTML complet** - Affichage avec totaux débit/crédit  
✅ **5. XSL CREDIT** - Filtrage des opérations de crédit  

## 🚀 Utilisation

```bash
# Validation DTD
xmllint --dtdvalid releve.dtd releve.xml

# Validation XSD
xmllint --schema releve.xsd releve_valide.xml

# Transformation XSL
xsltproc releve_html.xsl releve.xml > releve_complet.html
xsltproc releve_credit.xsl releve.xml > releve_credit.html
```

---
**DOUCOURE ABOUBAKAR**
