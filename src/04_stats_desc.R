# Répartition par pays
table(data_utile[,"CNT"])

# ESCS
hist(data_utile[,"ESCS"] %>% pull(), breaks = 50)
abline(v = mean(data_utile[,"ESCS"] %>% pull(), na.rm = T), col = "red", lwd = 3)
# Une valeur positive indique un statut socio-economique plus élevée (salaire, acces educ, etc...)
# Une valeur neg indique un statut plus faible 

# Genre
pie(table(data_utile[,"ST004D01T"]))

# Issus d'immigration
table(data_utile[,"IMMIG"])

# Grade
table(data_utile[,"GRADE"])

# ISCEDP
table(data_utile[,"ISCEDP"])

# EXPO21ST
hist(data_utile[,"EXPO21ST"] %>% pull(), breaks = 20)

# FAMCON
hist(data_utile[,"FAMCON"] %>% pull())

# STUDYHMW
barplot(table(data_utile[,"STUDYHMW"]))

