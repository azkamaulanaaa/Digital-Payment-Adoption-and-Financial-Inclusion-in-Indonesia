# Run from the repository root: Rscript "Run Analysis.R"
stopifnot(getRversion() >= "4.2.0", file.exists("Data/Source Register.csv"))
for (folder in c("Data/Processed", "Results/Tables", "Results/Figures")) dir.create(folder, recursive = TRUE, showWarnings = FALSE)

# ---- 1. Shared Functions ----
# Shared analysis functions (base R only)
read_data <- function(path) read.csv(path, check.names = FALSE, stringsAsFactors = FALSE, na.strings = c("", "NA"), fileEncoding = "UTF-8")
write_data <- function(x, path) { dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE); write.csv(x, path, row.names = FALSE, na = "NA", fileEncoding = "UTF-8") }
assert_columns <- function(d, cols) stopifnot(all(cols %in% names(d)))

# ---- 2. 01 Validate Sources ----
# Verify local raw data and source keys. No network requests.
sources <- read_data("Data/Source Register.csv")
assert_columns(sources, c("Source ID", "URL"))
stopifnot(!anyDuplicated(sources[["Source ID"]]), all(nzchar(sources[["Source ID"]])), all(grepl("^https?://", sources$URL)))
files <- list.files("Data/Raw", pattern = "[.]csv$", full.names = TRUE)
checks <- lapply(files, function(p) {
  d <- read_data(p); stopifnot(nrow(d) > 0, !anyDuplicated(d))
  if ("source id" %in% names(d)) stopifnot(all(!is.na(d[["source id"]]) & d[["source id"]] %in% sources[["Source ID"]]))
  data.frame(file = basename(p), rows = nrow(d), columns = ncol(d), missing_cells = sum(is.na(d)), md5 = unname(tools::md5sum(p)))
})
write_data(do.call(rbind, checks), "Results/Tables/Data Audit.csv")

# ---- 3. 02 Data Cleaning ----
# Preserve the original extracts. No imputation or fabricated observations.
files <- list.files("Data/Raw", pattern = "[.]csv$", full.names = TRUE)
for (p in files) {
  d <- read_data(p)
  if ("month" %in% names(d)) { stopifnot(!anyNA(as.Date(paste0(d$month,"-01")))); d <- d[order(d$month),,drop=FALSE] }
  write_data(d, file.path("Data/Processed",basename(p)))
}

# ---- 4. 03 Main Analysis ----
d <- read.csv("Data/Processed/QRIS Snapshots.csv", check.names=FALSE)
stopifnot(nrow(d)>1, all(d[["users million"]]>0), all(d[["merchants million"]]>0))
a <- d[d$period=="2023-12",]; b <- d[d$period=="2026-Q3",]; stopifnot(nrow(a)==1,nrow(b)==1)
out <- data.frame(metric=c("Users", "Merchants"), first=c(a[["users million"]],a[["merchants million"]]), last=c(b[["users million"]],b[["merchants million"]]))
out$change_percent <- 100*(out$last/out$first-1)
write.csv(out,"Results/Tables/Endpoint Changes.csv",row.names=FALSE)
png("Results/Figures/QRIS Snapshots.png",width=1400,height=850,res=140)
matplot(seq_len(nrow(d)),d[,c("users million","merchants million")],type="b",pch=c(16,17),lty=1,col=c("#126782","#c47e2c"),xaxt="n",xlab="Published snapshot (not equally spaced)",ylab="Millions",main="Reported QRIS ecosystem coverage")
axis(1,seq_len(nrow(d)),d$period,las=2,cex.axis=.75); legend("topleft",c("Users","Merchants"),col=c("#126782","#c47e2c"),pch=c(16,17),lty=1,bty="n"); dev.off()

t <- read_data("Data/Processed/QRIS Transaction Evidence.csv")
v <- t$value[t$period=="2026-H1" & t$metric=="transaction value"]; n <- t$value[t$period=="2026-H1" & t$metric=="transaction volume"]
stopifnot(length(v)==1,length(n)==1,n>0)
write_data(data.frame(period="2026-H1", implied_value_idr=v/n*1000),"Results/Tables/Implied Transaction Value.csv")

# ---- 5. 04 Robustness Checks ----
d <- read_data("Data/Processed/QRIS Snapshots.csv")
# Sensitivity to start snapshot; no annualization of irregularly spaced reports.
last <- d[nrow(d), ]
out <- data.frame(start = d$period[-nrow(d)], end = last$period, users_change_percent = 100*(last[["users million"]]/head(d[["users million"]], -1)-1), merchants_change_percent = 100*(last[["merchants million"]]/head(d[["merchants million"]], -1)-1))
write_data(out, "Results/Tables/Endpoint Sensitivity.csv")

writeLines(capture.output(sessionInfo()), "Results/R Session Information.txt")
message("Analysis completed successfully.")
