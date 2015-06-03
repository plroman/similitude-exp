#! /bin/bash
# Compiles the simulator

# Global constants and functions
cd $(dirname "$0")
. global.sh
cd "${OLDPWD}"


cd "${dir_simulator}"
javac -extdirs lib/ {algorithms,calculations,io,main,util}/*.java
