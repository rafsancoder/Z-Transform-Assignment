# Z-Transform and One-Sample Delay

## Objective
This assignment explores how finite discrete-time sequences relate to their Z-transforms, how a one-sample delay is represented by \(z^{-1}\), and how a two-tap FIR filter acts on the current and previous input samples. All examples use basic MATLAB functions; no Symbolic Math Toolbox is required.

## Files
- `z_transform_assignment.m` — MATLAB script for the original signal, delay, and two filters.
- `screenshots/part1_original_and_delayed.png` — original and one-sample delayed signals.
- `screenshots/part2_input_output.png` — input and output for the equal-weight filter.
- `screenshots/part3_modified_filter.png` — input and output for the modified filter.

## Part 1 — Signal and Z-transform
The input is `x = [1 2 1]`, starting at \(n=0\), and zero elsewhere.

\[
X(z) = 1 + 2z^{-1} + z^{-2}.
\]

![Original and delayed signals](screenshots/part1_original_and_delayed.png)

### Question 1 — Which sample does each term represent?
The term `1` corresponds to `x[0] = 1`. The term `2z^-1` corresponds to `x[1] = 2`, and `z^-2` corresponds to `x[2] = 1`. Each power of `z^-1` indicates the sample's index.

### Question 2 — Z-transform after one-sample delay
The delayed sequence is `[0 1 2 1]` for indices `n = 0, 1, 2, 3`.

\[
X_{\mathrm{delayed}}(z) = z^{-1}X(z) = z^{-1} + 2z^{-2} + z^{-3}.
\]

### Question 3 — Why does a delay multiply by `z^-1`?
The Z-transform of a sequence is the sum of terms \(x[n]z^{-n}\). Delaying every sample one position changes the exponent from \(-n\) to \(-(n+1)\), adding one factor of \(z^{-1}\) to every term. Therefore, a one-sample delay corresponds to multiplication by \(z^{-1}\).

## Part 2 — Equal-weight one-sample delay system
The filter is

\[
y[n] = 0.5x[n] + 0.5x[n-1], \qquad H(z) = 0.5 + 0.5z^{-1}.
\]

MATLAB coefficients: `b = [0.5 0.5]`, `a = 1`.

![Equal-weight filter input and output](screenshots/part2_input_output.png)

### Question 4 — Calculate the output by hand and compare with MATLAB
Assuming `x[-1] = 0` and `x[3] = 0`:

| Sample | Calculation | Result |
|---|---|---:|
| `y[0]` | `0.5(1) + 0.5(0)` | 0.5 |
| `y[1]` | `0.5(2) + 0.5(1)` | 1.5 |
| `y[2]` | `0.5(1) + 0.5(2)` | 1.5 |
| `y[3]` | `0.5(0) + 0.5(1)` | 0.5 |

MATLAB gives `[0.5 1.5 1.5 0.5]`, matching the manual calculation.

### Question 5 — Meaning of `b = [0.5 0.5]`
The first coefficient multiplies the current input `x[n]`, and the second multiplies the previous input `x[n-1]`. Both are 0.5, so they contribute equally to the output.

## Part 3 — Modified system
The modified filter is

\[
y[n] = 0.8x[n] + 0.2x[n-1], \qquad H(z) = 0.8 + 0.2z^{-1}.
\]

MATLAB coefficients: `b = [0.8 0.2]`, `a = 1`.

![Modified filter input and output](screenshots/part3_modified_filter.png)

The full output, including the final sample after the input ends, is `[0.8 1.8 1.2 0.2]`.

### Question 6 — Which input sample has more influence?
The current input `x[n]` has more influence because its weight is 0.8, compared with 0.2 for the previous input `x[n-1]`. The output therefore follows the current sample more strongly than in the equal-weight system.

## How to run
1. Open MATLAB Online or MATLAB Desktop.
2. Place `z_transform_assignment.m` in the working folder.
3. Run the script.
4. Check the Command Window output and the generated PNG figures in `screenshots/`.

Expected outputs:

```text
Part 2: 0.5  1.5  1.5  0.5
Part 3: 0.8  1.8  1.2  0.2
```
