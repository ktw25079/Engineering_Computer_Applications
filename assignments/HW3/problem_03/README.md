# HW3 · 문제 03: 복합하중 처짐의 중첩

## 요구사항

길이 5 m의 외팔보에 집중하중 $P$, 끝단 모멘트 $M$, 등분포하중 $w$를 조합해 가하고 자유단 처짐을 비교한다.

## 해결 방법

선형 탄성 조건에서 각 하중의 처짐을 더한다. `Defl_tot` 함수는 입력하지 않은 하중을 0으로 처리한다. [집중하중](../problem_01/README.md)은 50 kN, [모멘트와 등분포하중](../problem_02/README.md)은 각각 80 kN·m, 5 kN/m이다.

$$
y(x) = y_P(x) + y_M(x) + y_w(x)
$$

## 결과

P+M, P+w, P+M+w의 자유단 처짐은 각각 **0.440476 m, 0.353423 m, 0.496280 m**였다.

[실행 코드](main.m) · [계산 결과](results.txt) · [과제 목록](../README.md)

<a href="figure_01.png"><picture><source media="(prefers-color-scheme: dark)" srcset="../../../figures/beam-dark.png"><img src="../../../figures/beam.png" width="100%" alt="하중 조합별 외팔보 처짐"></picture></a>

[과제 원본 그래프](figure_01.png) · [그림 생성 코드](../../../plot_examples.m)

[복합하중 함수](Defl_tot.m)

## 실행 방법

이 폴더에서 MATLAB의 `main`을 실행한다. 과제 전체 실행은 상위 폴더의 `run_all`을 사용한다.
