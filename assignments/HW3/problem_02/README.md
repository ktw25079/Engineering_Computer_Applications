# HW3 · 문제 02: 모멘트와 등분포하중 처짐

## 요구사항

[문제 1](../problem_01/README.md)의 보에 끝단 모멘트 $M=80\ \mathrm{kN}\cdot\mathrm{m}$ 또는 등분포하중 $w=5\ \mathrm{kN/m}$를 적용해 처짐을 비교한다.

## 해결 방법

과제의 부호 규약에 따라 반시계 방향 모멘트를 양으로 둔다. 두 하중을 각각 적용하고 자유단 계산값을 해석식과 대조한다.

$$
y_M(x)=\frac{Mx^2}{2EI} \qquad y_M(L)=\frac{ML^2}{2EI}
$$

$$
y_w(x)=\frac{w x^2(x^2-4Lx+6L^2)}{24EI} \qquad y_w(L)=\frac{w L^4}{8EI}
$$

## 결과

자유단 처짐은 모멘트 하중에서 **0.142857 m**, 등분포하중에서 **0.055804 m**였다.

[실행 코드](main.m) · [계산 결과](results.txt) · [과제 목록](../README.md)

![MATLAB 실행 그래프](figure_01.png)

[Defl_M](Defl_M.m) · [Defl_w](Defl_w.m)

## 실행 방법

이 폴더에서 MATLAB의 `main`을 실행한다. 과제 전체 실행은 상위 폴더의 `run_all`을 사용한다.
