# HW5 · 문제 02: 다항함수의 수치미분

## 요구사항

구간 $[-5,5]$에서 격자 간격을 0.1로 두고 다항식의 수치 도함수를 구한다. 해석 도함수는 오차 검증에 사용한다.

$$
f(x)=12x^3-5x^2+3 \qquad f'(x)=36x^2-10x
$$

## 해결 방법

내부에서는 중앙차분을, 양 끝에서는 2차 정확도의 단측차분을 사용한다.

$$
D_h f(x_i)=\frac{f(x_i+h)-f(x_i-h)}{2h}
$$

이 다항식에서 절대오차는 내부에서 $12h^2$, 양 끝에서 $24h^2$이다. 간격을 반으로 줄이고 오차가 4분의 1로 줄어드는지 확인한다.

## 결과

h=0.1에서 최대 절대오차는 **0.24**, 내부 점에서는 **0.12**였다. h=0.05에서는 최대오차가 **0.06**으로 줄어 2차 수렴을 확인했다.

[실행 코드](main.m) · [계산 결과](results.txt) · [과제 목록](../README.md)

<a href="../../../figures/difference.png"><picture><source media="(prefers-color-scheme: dark)" srcset="../../../figures/difference-dark.png"><img src="../../../figures/difference.png" width="100%" alt="간격에 따른 수치미분 오차"></picture></a>

[과제 원본 그래프](figure_01.png) · [그림 생성 코드](../../../plot_examples.m)

## 실행 방법

이 폴더에서 MATLAB의 `main`을 실행한다. 과제 전체 실행은 상위 폴더의 `run_all`을 사용한다.
