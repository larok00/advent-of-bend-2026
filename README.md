# Advent of Code in Bend

This repository is for solving [Advent of Code](https://adventofcode.com/) problems in [Bend 2](https://github.com/bendlang/bend). Each day gets its own folder.

AI was used to implement the solutions,
laws and proofs for all days.

## Run a solution

Download your own input from the [Day 1 puzzle](https://adventofcode.com/2026/day/1) and save it locally as `day_01/input.txt`. Git ignores this file. With Bend 2 installed, run this from the repository root:

```bash
bend day_01/main.bend
```

To run on two CPU threads, build a native executable:

```bash
bend day_01/main.bend -o /tmp/advent-of-bend-day-01
/tmp/advent-of-bend-day-01 +RTS --threads 2
```

## Check the proofs

The specifications are in [LAWS.bend](LAWS.bend), and their proofs are in [PROOF.bend](PROOF.bend).

```bash
bend PROOF.bend --verdict
```
