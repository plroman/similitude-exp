ADAPTATION FOR THE MASSES: JAVA DECENTRALISED SOCIAL NETWORK SIMULATOR

- The program is a simulation of a decentralised social network, built for the
evaluation of P2P social recommendation concepts.

- The program takes an input of users and 'interests', and runs a decentralised
social recommendation service, outputting recall and precision metrics.


EXECUTION
=================================================
- The easiest is to run the simulations using the scripts in bin/ in numerical
  order, see the example below

- To run full simulations, datasets must first be refined. The refined datasets
  can then be used to do the experimentations.

  To perform the refinement, run calculations/CalcMain.java <config file>, where
  an appropriate file reader must be loaded (2 custom versions are included,
  with a standard JSON reader).

  calculations/DataSetRefiner.java is customised to the dataset, and would
  likely need adjustment to work with other datasets.

  You can use simulator/debug_calc.cfg as a base configuration file (see the
  comments in main/Config.java for more details).

- When a prepared dataset is available, run main/Main.java <config file> which
  will generate a database containing the results of the simulation.

  You can use simulator/debug_simu.cfg as a base configuration file (see the
  comments in main/Config.java for more details).


DATABASE ARCHITECTURE
=================================================
Each simulation has a unique identifier used for potential databses merges
Each simulation produces a database containing all the output

Table end_stats contains the statistics computed at the end of the experiment
Table exp_avgs contains the statistics computed each round (precision, recall...)
Table users_algo_history contains the algorithm history of each user


DEVELOPMENT TIPS
=================================================
- See the debug variables at the bottom of the configuration files

- If you plan of developing the 'calculations' part of the simulation (what is
  used by calculations/CalcMain.java), a good way of checking if you have
  introduced  bugs is by printing the number of users who have 1/2/3/4 best
  algos and the number of users using each algo.
  If these numbers are different after the code modification, then there is
  probably a mistake somewhere.

- Same comment for the 'main' part, with the number of users on a best algo and
  number of users using each algo.


EXAMPLES
=================================================
Production
-------------------------------------------------
# Fetch the twitter and movielens 1M datasets, put them in datasets/
http://ftaiani.ouvaton.org/ressources/onlyBayLocsAnonymised_21_Oct_2011.tgz'
http://grouplens.org/datasets/movielens

# Fetch the 2 needed jar and put them in simulator/lib
https://code.google.com/p/json-simple/
https://bitbucket.org/xerial/sqlite-jdbc

# Generate all the necessary config files (modify this script at will)
# You can add options described in bin/generate_cfg.sh to apply it to all
# the generated .cfg, see bin/generate_cfg.sh -h
bin/01* --runs 1 --rounds 10 --threadPoolSize 4

# Get the date of the day (format: 1970-12-31)
d=$(date +%F)

# Refine the dataset and compile the simulator
# You can use the "-f" option at the end of the command to run it in foreground
bin/02* results/${d}/dataset_refinement.cfg -c

# Wait for the refinement to end
tail -f results/${d}/*.log

# Runs all the simulations (need the refined dataset to do so)
for cfg in results/${d}/{static,similitude}_*.cfg; do bin/02* ${cfg}; done

# Wait for the simulations to end
tail -f results/${d}/*.log

# Extract some informations from the databases, to generate .csv
bin/03* results/${d}/*.db

# Copy the .csv to another directory for the graph generating script
bin/04* results/${d}

# Create the graphs
bin/05*

# You can now access the plots in pdf
evince figures/tmp_plot/*.pdf
open   figures/tmp_plot/*.pdf


Debug
-------------------------------------------------
# Debug CalcMain
cd simulator
../bin/02* debug_calc.cfg -c -f

# Debug SimuMain
tar xzf results/2015-01-03.tgz --directory=results
cd simulator
../bin/02* debug_simu.cfg -c -f
