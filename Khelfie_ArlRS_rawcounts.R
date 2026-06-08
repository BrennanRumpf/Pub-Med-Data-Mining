library(readr)
df <- read.delim(
  "Khelfie ArlRS rawcount.txt",
  header = TRUE,
  sep = "\t",
  quote = "\"",
  na.strings = c("NA", "")
)

head(df)
str(df)

library(dplyr)
genes <- c(
  "NWMN_RS05440", 
  "NWMN_RS05445", 
  "NWMN_RS05450", 
  "NWMN_RS05455", 
  "NWMN_RS03425", 
  "NWMN_RS03430", 
  "NWMN_RS03435", 
  "NWMN_RS03440")

gene_table <- df |>
  filter(Txpt.label%in%genes) |>
  mutate(Txpt.label = factor(Txpt.label, levels = genes)) |>
  arrange(Txpt.label)

write.csv(
  gene_table,
  "genes_of_interest.csv",
  row.names = FALSE
)
echo "# Pub-Med-Data-Mining" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/BrennanRumpf/Pub-Med-Data-Mining.git
git push -u origin main
