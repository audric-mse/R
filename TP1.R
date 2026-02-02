'1. Importer les jeux de données'

dfmanga = read.csv("C:/Users/amasse/Documents/manga.csv", header = TRUE, sep = ",", dec = ".")
dfanime = read.csv("C:/Users/amasse/Documents/anime.csv", header = TRUE, sep = ",", dec = ".")
class(dfmanga)
class(dfanime)

'2. Afficher les jeux de données dans des vues pour les visualiser'

View(dfmanga)
View(dfanime)

'3.Afficher le nombre de lignes et colonnes avec la fonction dim()'

dim(dfanime)
dim(dfmanga)

'4. Calculer la moyenne de la variable Score pour les deux dataframe. Quelle est la moyenne la plus élevée ?'

if (mean(dfanime$Score) > mean(dfmanga$Score)){
  "Les animes ont la moyenne la plus élevée."
}else{
  "Les mangas ont la moyenne la plus élevée."
}

'5. Calculer le nombre total de votes de la variable Vote pour les deux dataframe. Ou y a t-il le plus de votes ?'

if (sum(dfanime$Vote) > sum(dfmanga$vote)){
  "Les animes ont le plus de votes."
}else{
  "Les mangas ont le plus de votes."
}

'6. Calculer l écart-type des notes de la variable Score pour les deux dataframe. Ou est l échantillon le plus homogènes au niveau des Score'

if (sd(dfmanga$Score)> sd(dfanime$Score)){
  "Les animes sont plus homogènes."
}else{
  "Les mangas sont plus homogènes."
}

'7. Calculer les déciles des notes de la variable Score pour les deux dataframe. Quelle dataframe a le décile 1 le plus petit ?'

quantile(dfmanga$Score,seq(0.1,0.9,0.1))
quantile(dfanime$Score,seq(0.1,0.9,0.1))

'Les fonctions subset(), table() et prop.table()'
'Filtre manga'
'1. Combien de Manga ont une note strictement supérieure à 9/10'

mun = subset(dfmanga, Score > 9)
nrow(un)

'2.Combien de Manga ont 200000 votes ou plus ?'

mdeux = subset(dfmanga, Vote > 200000)
nrow(mdeux)

'3.Combien de Manga ont strictement plus de 200000 votes et plus de 8/10 ?'

mtrois = subset(dfmanga, Vote >= 200000 & Score >= 8)
nrow(mtrois)

'4. Combien de Manga ont une note comprise entre 7/10 et 8/10 ?'

mquatre = subset(dfmanga, Score >= 7 & Score <= 8)
nrow(mquatre)

'Filtre anime'
'1.Calculer les effectifs de la variable Rating(). Combien de modalité de la variable existe-t-il ? Calculer ensuite les effectifs en pourcentage.'

effrat = table(dfanime$Rating)
print(effrat)
length(effrat)
prop.table(effrat)

'2. Combien d Anime sont concernés par le Rating : R - 17+ (violence & profanity) ?'

adeux = subset(dfanime, Rating == "R - 17+ (violence & profanity)")
nrow(adeux)

'3. Combien d Anime sont concernés par le Rating : R - 17+ (violence & profanity) et ont une note supérieur à 8/10 ?'

atrois = subset(dfanime, Rating == "R - 17+ (violence & profanity)" & Score > 8)
nrow(atrois)

'4. Combien d Anime ne correspondent pas au Rating : R - 17+ (violence & profanity) ?'

aquatre = subset(dfanime, Rating != "R - 17+ (violence & profanity)")
nrow(aquatre)

'5. Combien d Anime correspondent au Rating : PG - Children et G - All Ages ?'

acinq = subset(dfanime, Rating %in% c("PG - Children","G - All Ages"))
nrow(acinq)

'6.'

asix = subset(dfanime, !Rating %in% c("PG - Children","G - All Ages"))
nrow(asix)

'7.'

asept = subset(dfanime, Score >= 9 | Vote > 400000)
nrow(asept)

'Les fonctions rbind() et write.table()'
'1. Modifier les deux dataframe en ne conservant que les variables : Title,Score,Vote,Ranked.'

dfmanga[,c("Title", "Score","Vote", "Ranked")]
dfanime[,c("Title", "Score","Vote", "Ranked")]

'2.Pour chaque dataframe créer une colonne Type avec pour valeur Anime ou Manga selon l objet.'

dfanime$Type = "Anime"
dfmanga$Type = "Manga"

'3. Compiler les deux dataframe avec la fonction rbind() dans un objet appelé dfConcat. Vérifier le résultat avec dans une vue.'

dfConcat = rbind(dfanime, dfmanga)
View(dfConcat)

'4. Exporter le dataframe dans un fichier csv nommée ExportTp1.csv avec la fonction write.table.'

write.table(dfConcat, file = "C:/Users/amasse/Documents/ExportTp1.csv", sep = ",", dec = ".", row.names = FALSE, col.names = TRUE)




