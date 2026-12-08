# Reproducible analysis of an intensive longitudinal depression time series

Open Materials for Brandmaier (in press), *Reproducible Workflows for Intensive 
Longitudinal Data Analysis in R*. Data: Kossakowski et al. (2017),
doi:10.5334/jopd.29 (CC BY 4.0).

## Reproduce the report

Requirements: `git`, `make`, and Docker. R is **not** needed. 
The following commands download the repository from github, create the docker
image from the recipe and build the output file inside the container.

```
git clone <this repository>
cd <this repository>
# place the data file at data/ESMdata.csv (see https://osf.io/j4fg8)
make docker            # build the image
make all DOCKER=TRUE   # render esm_depression_trend.html inside the container
```

Instead of rebuilding the image, you can download the image
that I build and shared on Zenodo (DOI: [10.5281/zenodo.24968766](https://zenodo.org/records/24968766)).
Instead of running `make docker`above, run this once you downloaded the image file `03_repro-1.0-linux-amd64.tar.gz`:

```
docker load --input 03_repro-1.0-linux-amd64.tar.gz 
```

## Files

| File | Purpose |
|---|---|
| `esm_depression_trend.Rmd` | Report; the `repro:` YAML block declares packages, script, data |
| `R/analysis.R` | The analysis code, in named chunks pulled into the report |
| `setup_repro.R` | One-time script that generated the files below with `repro` |
| `Dockerfile`, `.repro/` | Container definition (generated; edit `.repro/Dockerfile_manual`) |
| `Makefile`, `.repro/Makefile_*` | Build recipe (generated) |
| `output/` | Saved model and figure (not tracked) |
| `export_docker_image.sh` | For internal purposes only. Used to export the Docker image to share on zenodo |

