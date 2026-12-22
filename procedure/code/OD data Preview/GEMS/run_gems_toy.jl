# Toy test: GEMS (v1.4.0) on the synthetic Barcelona population.
#
# Put this file in one folder together with gems_population.csv, then in Julia:
#     cd("D:/Thesis/gems_toy")        # <- your folder
#     include("run_gems_toy.jl")
#
# What it does
#   - loads 10,000 agents (households, offices, school classes from step 3;
#     office districts come from MITMA home->work shares)
#   - infects 0.2 % at the start (= 20 people, same as the MEmilio run)
#   - runs 60 days with GEMS default disease parameters
#   - saves every infection (who, when, where) to gems_infections.csv
#
# No geography is set: GEMS' AGS field only accepts German municipality codes.
# Districts are added afterwards from person_zone.csv.

using GEMS, CSV, DataFrames

t0 = time()
sim = Simulation(
    population      = "gems_population.csv",
    infected_fraction = 0.002,
    stop_criterion  = TimesUp(limit = 60),
    seed            = 42,
)
t_build = time() - t0

t1 = time()
run!(sim)
t_run = time() - t1

inf = infections(sim)
CSV.write("gems_infections.csv",
          select(inf, :tick, :id_a, :id_b, :setting_type, :progression_category))

open("gems_run_info.txt", "w") do io
    for out in (stdout, io)
        println(out, "GEMS version: ", pkgversion(GEMS))
        println(out, "infections logged: ", nrow(inf))
        println(out, "build ", round(t_build, digits = 2), " s | run ", round(t_run, digits = 2), " s")
    end
end
println("Done. Review gems_infections.csv and gems_run_info.txt")
