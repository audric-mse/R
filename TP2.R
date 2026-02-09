'Exercice 1 - Importer les données'
'1.Importez le fichier'
df = read.csv(file ="C:/Users/amasse/Documents/fao.csv", header= TRUE, sep = ";", dec = ",")
'2.Combien de pays sont présents dans ce dataset ?'
nrow(df)
'3.'
summary(df)
'Exercice 2 - Statistiques descriptives'
'1.'
mean(df[,2])
'2.'
sum(df$Population, na.rm=TRUE) 'na.rm sert à supprimer les valeurs manquantes'
'3.'
sd(df$Export_viande, na.rm= TRUE)
sd(df$Import_viande, na.rm= TRUE)
'4'
median(df$Prod_viande,na.rm = TRUE)
'5'
quantile(df$Dispo_alim, na.rm = TRUE)
'6'
quantile(df$Import_viande, na.rm = TRUE, seq(0,1,0.01))
'Exercice 3 - Tris et filtres'
'1'
rang = order(df$Population, decreasing = FALSE)
resultat = head(df[rang,], n = 5)
View(resultat)
'2'
rang = order(df$Population, decreasing = TRUE)
resultat = head(df[rang,], n = 5)
View(resultat)
'3'
rang = order(df$Prod_viande, decreasing = TRUE)
resultat = head(df[rang,], n= 5)
View(resultat)
'4'
rang = order(df$Prod_viande)
resultat = head(df[rang,], n= 5)
View(resultat)
'5'
resultat = subset(df, Dispo_alim >= 2300)
View(resultat)
'6'
resultat = subset(df, Dispo_alim > 3500 & Import_viande >= 1000)
View(resultat)
'7'
resultat = subset(df ,Nom == c("France","Belgique"))
View(resultat)

'Exercice 4 - Modifier le dataframe'
'1.'
df$Part_export = df$Export_viande/df$Prod_viande
'2'
df$dispo_alim_pays = df$Dispo_alim * df$Population
'3'
write.table(df, file = "ExportTP2.csv")
'4'
sum(df$dispo_alim_pays, na.rm = TRUE)
'5'
dispo_alim_mondiale/2300
'Exercice 5 - Correlation'
'1'
plot(x = df$Prod_viande,y = df$Export_viande, main = "Pays : Prod_viande / Export_viande")
'2'
cor(x = df$Prod_viande,y = df$Export_viande)
'3 '
matricecor = round(cor(df[,-1] , use = "complete.obs"), 2)
View(matricecor)
'4 '
install.packages("corrplot")
library(corrplot)
'5'
corrplot(matricecor, method="circle")