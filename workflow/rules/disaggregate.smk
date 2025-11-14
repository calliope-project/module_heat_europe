rule demand_heat_raster:
    message:
        "Disaggregate annual demand to raster."
    input:
        demand="results/national/timeseries/heat_demand.csv",
        cop="results/national/timeseries/heat_pump_cop.csv",
        countries="resources/user/national.geojson",
        population="resources/user/population_clean.tif",
    output:
        output_data="results/raster/demand_raster.nc",
        output_profiles="results/raster/demand_countries_profiles.parquet",
        output_map="results/raster/demand_raster_map.png",
    log:
        "logs/demand_heat_raster.log",
    conda:
        "../envs/gregor.yaml"
    script:
        "../scripts/demand_heat_raster.py"


rule demand_heat_polygon:
    message:
        "Aggregate annual demand to shapes and scale with profile."
    input:
        demand_raster="results/raster/demand_raster.nc",
        demand_profiles="results/raster/demand_countries_profiles.parquet",
        shapes="resources/user/shapes_{name_shapes}.parquet",
    output:
        output_data="results/{name_shapes}/demand_heat_profiles_MW.parquet",
        output_plot="results/{name_shapes}/demand_heat_profiles.png",
        output_map="results/{name_shapes}/demand_heat_map.png",
    log:
        "logs/demand_heat_polygon_{name_shapes}.log",
    conda:
        "../envs/gregor.yaml"
    script:
        "../scripts/demand_heat_polygon.py"
