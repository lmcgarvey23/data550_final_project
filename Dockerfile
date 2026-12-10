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
COPY report report
COPY Makefile .

RUN mkdir final_report

CMD make report && mv report/final_report.html final_report