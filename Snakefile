configfile: "heat/config/default.yaml"

module module_heat:
    snakefile:
        "heat/workflow/Snakefile"
    config: config
    prefix: "results/module_heat"

use rule * from module_heat as module_heat_*

rule all:
    message: "Generate output for 'heat'."
    input:
        expand("results/module_heat/results/{shapes}/timeseries/heat_pump_cop.csv", shapes="national"),
        expand("results/module_heat/results/{shapes}/timeseries/heat_demand.csv", shapes="national")