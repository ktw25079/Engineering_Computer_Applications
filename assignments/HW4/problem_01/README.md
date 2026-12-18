# HW4 · 문제 01: n-Link 클래스와 3링크 애니메이션

## 요구사항

길이가 2 m, 1.5 m, 1 m인 링크를 연결하고, 0초부터 5초까지 0.01초 간격으로 끝점 위치를 구한다. 각 링크의 초기각은 $(\pi/4,-\pi/6,\pi/3)$ rad, 각속도는 $(2\pi,-\pi/2,\pi)$ rad/s이다.

## 해결 방법

`Link` 핸들 클래스에서 길이와 각도, 시작점, 종속 속성 `end_pos`를 관리한다. 각도는 고정 좌표계 기준의 절대각이다. 원점에서 출발해 앞 링크의 끝점을 다음 링크의 시작점으로 사용한다.

$$
\theta_i(t)=\theta_i(0)+\omega_i t
$$

$$
\mathbf{p}_i(t)=\mathbf{p}_{i-1}(t)+L_i\begin{bmatrix}\cos\theta_i(t)\\ \sin\theta_i(t)\end{bmatrix}
$$

501개 시점에서 링크 길이를 검사하고, 시작과 종료 시점의 끝점은 삼각함수로 별도 계산해 대조한다. GIF는 다섯 시점마다 한 프레임을 저장한다. 링크 수를 바꾸려면 `lengths`, `init_angles`, `rates`의 원소 수를 맞춘다.

## 결과

3링크 끝점은 t=0 s의 **[3.213252, 1.530239] m**에서 t=5 s의 **[0.164214, −0.750850] m**로 이동했다. **501개 시점**의 궤적과 **101프레임 GIF**를 저장했다.

[실행 코드](main.m) · [계산 결과](results.txt) · [과제 목록](../README.md)

<a href="figure_01.png"><picture><source media="(prefers-color-scheme: dark)" srcset="../../../figures/arm-dark.gif"><img src="../../../figures/arm.gif" width="100%" alt="3링크 로봇팔의 끝점 궤적"></picture></a>

[과제 원본 그래프](figure_01.png) · [그림 생성 코드](../../../plot_examples.m)

[Link 클래스](Link.m) · [GIF 결과](Result.gif) · [끝점 궤적 CSV](trajectory.csv) · [GIF 작성 함수](save_animation.m)

## 실행 방법

이 폴더에서 MATLAB의 `main`을 실행한다. 과제 전체 실행은 상위 폴더의 `run_all`을 사용한다.
