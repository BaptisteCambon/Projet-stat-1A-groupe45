# Répartition par pays
table(data_utile[,"CNT"])

# ESCS
hist(data_utile[,"ESCS"], breaks = 50)
abline(v = mean(data_utile[,"ESCS"], na.rm = T), col = "red", lwd = 3)
# Une valeur positive indique un statut socio-economique plus élevée (salaire, acces educ, etc...)
# Une valeur neg indique un statut plus faible 

