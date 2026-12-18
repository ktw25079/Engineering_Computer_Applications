# MATLAB 로봇팔 운동학과 수치해석

MATLAB으로 공학 문제 37개를 풀었습니다. 로봇팔은 매 시점의 링크 길이를 검사하고, 외팔보는 하중별 처짐을 더해 복합하중 결과와 대조했습니다. 수치미분과 자유진동은 해석해를 기준으로 오차를 계산했습니다.

[전체 과제 목록](assignments/README.md) · [검증 기록](docs/validation.md) · [그래프 생성 코드](plot_examples.m)

## 대표 문제와 계산 결과

<table>
<tr>
<th width="50%"><a href="assignments/HW4/problem_01/README.md">3링크 로봇팔의 끝점 궤적</a></th>
<th width="50%"><a href="assignments/HW3/problem_03/README.md">하중 조합별 외팔보 처짐</a></th>
</tr>
<tr>
<td width="50%"><a href="assignments/HW4/problem_01/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="figures/arm-dark.gif"><img src="figures/arm.gif" width="100%" alt="3링크 로봇팔의 끝점 궤적"></picture></a></td>
<td width="50%"><a href="assignments/HW3/problem_03/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="figures/beam-dark.png"><img src="figures/beam.png" width="100%" alt="하중 조합별 외팔보 처짐"></picture></a></td>
</tr>
<tr>
<td valign="top">길이 2 m, 1.5 m, 1 m의 링크를 연결해 5초 동안 501개 자세를 계산했습니다. 청록색 선은 끝점이 지나온 경로입니다.</td>
<td valign="top">5 m 외팔보에 집중하중과 등분포하중을 가한 뒤 끝단 모멘트 80 kN·m를 더하자 자유단 처짐이 <b>0.353 m에서 0.496 m</b>로 커졌습니다.</td>
</tr>
<tr>
<th width="50%"><a href="assignments/HW5/problem_02/README.md">간격에 따른 수치미분 오차</a></th>
<th width="50%"><a href="assignments/HW5/problem_05/README.md">질량–스프링 자유진동</a></th>
</tr>
<tr>
<td width="50%"><a href="assignments/HW5/problem_02/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="figures/difference-dark.png"><img src="figures/difference.png" width="100%" alt="간격에 따른 수치미분 오차"></picture></a></td>
<td width="50%"><a href="assignments/HW5/problem_05/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="figures/spring-dark.png"><img src="figures/spring.png" width="100%" alt="질량–스프링 자유진동"></picture></a></td>
</tr>
<tr>
<td valign="top">격자 간격을 0.10에서 0.05로 줄이자 최대 절대오차가 <b>0.24에서 0.06</b>으로 줄었습니다. 간격을 절반으로 줄였을 때 오차가 ¼로 줄어 2차 수렴을 확인했습니다.</td>
<td valign="top">2 kg 질량을 2 m 당겼다가 정지 상태에서 놓았습니다. 5초 동안 <code>ode45</code>로 구한 변위와 해석해의 최대 차이는 <b>1.05 × 10⁻⁹ m</b>였습니다.</td>
</tr>
</table>

## 실행 방법

MATLAB에서 저장소 루트를 현재 폴더로 열고 원하는 명령을 실행합니다.

~~~matlab
run_homework   % HW1–HW5 계산과 검증
plot_examples  % 대표 문제 그림과 GIF 생성
~~~

[전체 실행 코드](run_homework.m)는 과제별 계산과 검증을 수행합니다. 한 문제만 실행하려면 해당 폴더에서 `main`을 실행합니다. 위의 그림을 다시 만들려면 맑은 고딕 또는 Noto Sans CJK KR 글꼴이 필요합니다. 결과는 `figures/`에 따로 저장됩니다.
