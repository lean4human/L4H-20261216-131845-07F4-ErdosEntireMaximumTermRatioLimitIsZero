# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős’s question on a zero limit for the maximum-term ratio of a transcendental entire function

## Original statement

    If $\lim_{r\to\infty}m(r)/M(r)$ exists, must it equal $0$?

## Source or original work

    Paul Erdős, Some unsolved problems (1961), p. 249, Section IV, item 5, first question.

## Definitions and assumptions

    Let $f(z)=\sum_{n=0}^{\infty}a_nz^n$ be a transcendental entire function with complex coefficients $a_n$. For $r>0$, write
    $$
    m(r)=\max_{n\geq 0}|a_n|r^n,\qquad M(r)=\max_{|z|=r}|f(z)|.
    $$

## Source attribution

Authors: Paul Erdős

Location: Printed p. 249, Section IV, item 5, first question. Rényi PDF p. 29.

Erdős credits J. Clunie with proving that for nonnegative coefficients the limit, when it exists, must be zero. Erdős’s 1982 survey separately credits J. Clunie and W. K. Hayman with constructing entire functions whose ordinary limit is positive.

Previous manuscript commit: `2a583c24d0c592517a49d7225c1eb0119ffc804b`

## 中文题名

埃尔德什关于超越整函数最大项与最大模之比的零极限问题

## 中文题面

若 $\lim_{r\to\infty}m(r)/M(r)$ 存在，它是否必为 $0$？

## 中文假设

设 $f(z)=\sum_{n=0}^{\infty}a_nz^n$ 为超越整函数，系数 $a_n$ 为复数。对 $r>0$，记
$$
m(r)=\max_{n\geq 0}|a_n|r^n,\qquad M(r)=\max_{|z|=r}|f(z)|.
$$

## 中文来源说明

保罗·埃尔德什（Paul Erdős），《Some unsolved problems》（1961），印刷第 249 页，第 IV 节第 5 项第一问。
