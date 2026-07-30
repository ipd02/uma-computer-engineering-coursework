# Provenance and publication notice

## Provenance

This repository was curated in 2026 from Ignacio Pineda's local archive of
coursework for the Computer Engineering degree at the University of Malaga.
It is not affiliated with or endorsed by the university.

The MATLAB perceptron preserves the algorithm and bias convention of Ignacio's
original course implementation. It was consolidated into a small public API,
given deterministic sample data, and stripped of `.mat` dependencies and
plotting-only helpers for publication.

The Hopfield examples derive from Ignacio's `TSP/TSP.m`, `TSP/prueba.m`, and
`P5/NtorresSec.m`. They retain the original binary state representation,
row/column inhibition, distance coupling, and sequential update approach. The
publication version separates functions from demos, validates inputs, closes
the TSP tour edge, and uses the technically accurate name N-rooks because the
original network does not constrain diagonals.

The bounded-knapsack implementation derives from Ignacio-attributed
`MochilaPD.java`; the dynamic-programming recurrence and solution
reconstruction were retained while course model and utility dependencies were
removed. The Sudoku implementation derives from Ignacio-attributed
`TableroSudoku.java`; board parsing, constraint checks, and row-major
backtracking were packaged as one standalone solver. Mojibake in the archived
comments was not carried into the UTF-8 publication files.

## License boundary

The MIT License applies to the Ignacio-authored source code and documentation
in this curated repository. No third-party course material is included.

## Deliberate exclusions

The following categories were reviewed but not transferred:

- NICS, honeynet, final-degree-project (TFG), and TLP material.
- Packet captures, keys, certificates, encrypted key blobs, and protocol
  submissions containing identity fields.
- Wuolah material, professor or Pepe Gallardo scaffolding, test runners,
  professor-owned harnesses, and group work.
- Third-party or class datasets without clear redistribution rights.
- Generated PDFs, HTML, images, archives, binaries, build output, and IDE state.
- Incomplete MATLAB templates, including ELM and multilayer-network exercises,
  and every `.mat` input file.
- Robotics material derived from upstream notebooks or libraries.
- Professor-owned Java tests, runners, model classes, and support utilities.
- Formal-language submissions whose original proofs did not meet the quality
  bar for this curated repository.
- Small C, C++, Java, ARM, SQL, and security exercises whose provenance or
  standalone value was not strong enough for a public portfolio.
