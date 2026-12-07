# Artifact documentation

Start with the [repository README](../README.md) for the numerical results and exact proof status. See the [release checklist](RELEASE_CHECKLIST.md) before distributing the artifact.

## Common entry points

```sh
python3 tools/reproduce.py test
python3 tools/reproduce.py core
python3 tools/reproduce.py census --size 10
```

The census command emits or selects source. Add `--build` to ask Lean to check it. Read the reported scope: source generation, coverage, a witness, and an exact theorem make different claims. The existing model-specific commands remain supported.

## Research and proof guides

- [Numerical theorem index](THEOREM_INDEX.md)
- [Finder and exporter](FINDER.md)
- [Census data](CENSUS.md)
- [Proof methods](PROOF_METHODS.md)
- [Size-eleven proofs and fixed-input frontier](../research/size-11/README.md)
- [Fixed-input size-10 proof](../research/fixed-input-size-10/exact/README.md)
- [Related work and attribution](RELATED_WORK.md)
- [Historical build log](../REPOSITORY_BUILD_LOG.txt)
