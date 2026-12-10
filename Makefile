# Build the final report with:  make report
# (run from the project root)
.PHONY: all report clean install docker-build docker-run

all: report

report: final_report.html

final_report.html: final_report.Rmd output/table1.rds output/class_counts.rds output/figure1_age_boxplot.png
	Rscript -e "rmarkdown::render('final_report.Rmd')"

output/heart_clean.rds: code/01_clean_data.R data/processed.cleveland.csv
	Rscript code/01_clean_data.R

output/table1.rds output/class_counts.rds: code/02_make_table.R output/heart_clean.rds
	Rscript code/02_make_table.R

output/figure1_age_boxplot.png: code/03_make_figure.R output/heart_clean.rds
	Rscript code/03_make_figure.R

clean:
	rm -f output/*.rds output/*.png final_report.html report/final_report.html

install:
	Rscript -e "renv::restore(prompt = FALSE)"

docker-build:
	docker build --platform linux/amd64 -t lmcgarvey23/data550_final_report .

docker-run:
	mkdir -p report
	docker run --rm --platform linux/amd64 -v "$(CURDIR)/report:/project/report" lmcgarvey23/data550_final_report