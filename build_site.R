dir.create("docs", showWarnings = FALSE)

rmarkdown::render_site()

dir.create(file.path("docs", "images"), showWarnings = FALSE, recursive = TRUE)
dir.create(file.path("docs", "files"), showWarnings = FALSE, recursive = TRUE)

static_files <- c(
  "styles.css",
  "header.html",
  "Ed_stats_summary.html",
  "HPV_dashboard-static.html"
)
existing_static <- static_files[file.exists(static_files)]

if (length(existing_static) > 0) {
  file.copy(existing_static, "docs", overwrite = TRUE)
}

if (dir.exists("HPV_Dashboard_static_files")) {
  dir.create(file.path("docs", "HPV_Dashboard_static_files"), showWarnings = FALSE, recursive = TRUE)
  file.copy(
    list.files("HPV_Dashboard_static_files", full.names = TRUE, all.files = TRUE, no.. = TRUE),
    file.path("docs", "HPV_Dashboard_static_files"),
    overwrite = TRUE,
    recursive = TRUE
  )
}

image_files <- list.files("images", full.names = TRUE, all.files = FALSE, no.. = TRUE)
if (length(image_files) > 0) {
  file.copy(image_files, file.path("docs", "images"), overwrite = TRUE)
}

resume_files <- list.files("files", full.names = TRUE, all.files = FALSE, no.. = TRUE)
if (length(resume_files) > 0) {
  file.copy(resume_files, file.path("docs", "files"), overwrite = TRUE)
}
