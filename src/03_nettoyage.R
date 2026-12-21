# Liste de toutes les variables
varnames <- colnames(data_raw)

# Liste des variables possiblement utiles
var_keep <- c("CNT", "OECD", "STRATUM", "ESCS", "ST004D01T", "IMMIG",
             "REPEAT", "GRADE", "ISCEDP", "DISCLIM", "TEACHSUP", "COGACRCO",
             "COGACMCO", "RELATST", "EXPOFA", "EXPO21ST", "FAMCON", "STUDYHMW",
             "SKIPPING", "TARDYSD", "MISSSC", "ANXMAT", "MATHEFF", "MATHEF21",
             "MATHPERS", "MATHPREF", "MATHEASE", "MATHMOT", "GROSAGR",
             "PERSEVAGR", "STRESAGR", "EXPECEDU", "BELONG", "BULLIED",
             "FEELSAFE", "SCHRISK", "SCHSUST", "LEARRES", "PROBSELF",
             "FAMSUPSL", "SDLEFF", "ST347Q01JA", "EFFORT1", "EFFORT2")

# Existe-t-elles ?
for (i in var_keep) {
  if (sum(i == varnames) == 0){
    cat(i) 
  }
}

# On garde un df avec uniquement les var utiles + scores
data_utile <- data_raw %>% select(all_of(var_keep), starts_with("PV"))

# 0 = pas OCDE, 1 = OCDE (on garde uniquement les membres de l'OCDE)
data_utile <- data_utile %>% filter(OECD == 1)

data_utile$CNT <- as.character(as_factor(data_utile$CNT))

