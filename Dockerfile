FROM rocker/tidyverse:4.6.1

RUN mkdir /project
WORKDIR /project

COPY .Rprofile .
COPY renv.lock .
RUN mkdir renv
COPY renv/activate.R renv
COPY renv/settings.json renv
RUN Rscript -e "renv::restore(prompt=FALSE)"

RUN mkdir output
COPY data data
COPY code code
COPY final_report.Rmd .
COPY Makefile .

RUN mkdir report

CMD ["sh", "-c", "make -B final_report.html && cp final_report.html report/"]