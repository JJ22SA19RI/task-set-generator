# Task Set Generator for Non-Preemptive Periodic Moldable Gang Tasks

This repository provides an automatic **task-set generator** for multiprocessor real-time systems, following the model presented in:

> G. Nelissen, J. Marcè i Igual, and M. Nasri, [“Response-time analysis for non-preemptive periodic moldable gang tasks”](http://dagstuhl.sunsite.rwth-aachen.de/volltexte/2022/16329/pdf/LIPIcs-ECRTS-2022-12.pdf), *Proceedings of the 34th Euromicro Conference on Real-Time Systems (ECRTS 2022), pp. 12:1–12:22, July 2022*.

The generator creates task sets for experimental evaluation of scheduling algorithms and response-time analysis of **non-preemptive periodic moldable gang tasks**.

---

## Overview

The function `generate_task_set()`:

- Generates multiple task sets.
- Distributes total system utilization according to a target value.
- Generates task periods using a log-uniform distribution.
- Ensures the hyperperiod does not exceed a maximum number of jobs.
- Defines deadlines proportional to task periods.
- Generates rigid and moldable tasks with configurable parallelism.
- Exports each generated task set to a `.txt` file.

Each output file corresponds to one independent experimental instance.

---

## Dependency

This project depends on the MATLAB function [Random Vectors with Fixed Sum](https://www.mathworks.com/matlabcentral/fileexchange/9700-random-vectors-with-fixed-sum)

---

## Experimental Configuration

Main configurable parameters:

- `numTaskSets` – number of task sets per configuration
- `n` – number of tasks
- `m` – number of cores
- `U_values` – system utilization list
- `P_min`, `P_max` – allowed parallelism range
- `Tmin`, `Tmax` – period intervals
- `deadline_factor` – deadline multiplier (D = d × T)
- `folder` - folder to store the generared files

## How to use

The script runs on:
- MATLAB  
- GNU Octave  

To generate task sets:

```octave generate_task_set.m```


