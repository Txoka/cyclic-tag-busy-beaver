# Regression tests

From the repository root:

```sh
python3 tools/reproduce.py test
```

Runs the Python discovery/finder regressions. The independent bounded replay has its own instructions in [the fixed-input size-10 research artifact](../research/fixed-input-size-10/README.md). These checks do not replace the Lean proof build.
