# HW5 · 문제 05: 질량–스프링 자유진동

## 요구사항

질량 2 kg, 스프링 상수 10 N/m인 1자유도 진동계의 변위·속도·가속도를 5초 동안 구한다. 초기 변위는 2 m이고, 주어지지 않은 초기 속도는 0 m/s로 가정한다.

## 해결 방법

운동 방정식을 1차 연립 미분방정식으로 바꾸어 `ode45`로 푼다. 가속도는 스프링 힘을 질량으로 나누어 계산한다.

$$
\dot{x}=v \qquad \dot{v}=-\frac{k}{m}x \qquad \omega=\sqrt{\frac{k}{m}}
$$

아래 해석해로 변위를 검증하고 운동에너지와 탄성에너지의 합이 일정한지 확인한다.

$$
x(t)=x_0\cos(\omega t)+\frac{v_0}{\omega}\sin(\omega t)
$$

## 결과

고유각진동수는 **2.236068 rad/s**였다. 해석해 대비 최대 위치오차는 약 **1.05×10⁻⁹ m**, 상대 에너지 변화는 약 **1.15×10⁻⁹**였다.

[실행 코드](main.m) · [계산 결과](results.txt) · [과제 목록](../README.md)

<a href="../../../figures/spring.png"><picture><source media="(prefers-color-scheme: dark)" srcset="../../../figures/spring-dark.png"><img src="../../../figures/spring.png" width="100%" alt="질량–스프링 자유진동"></picture></a>

[과제 원본 그래프](figure_01.png) · [그림 생성 코드](../../../plot_examples.m)

## 실행 방법

이 폴더에서 MATLAB의 `main`을 실행한다. 과제 전체 실행은 상위 폴더의 `run_all`을 사용한다.
