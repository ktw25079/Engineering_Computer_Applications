function plot_examples()
% Rebuild only the four illustrated examples. Original homework output is preserved.
root = fileparts(mfilename('fullpath'));
hw = fullfile(root,'assignments');
out = fullfile(root,'figures');
if ~isfolder(out), mkdir(out); end
prev = path; restore = onCleanup(@() path(prev));
addpath(fullfile(hw,'HW3','problem_03'));
trajectory = readmatrix(fullfile(hw,'HW4','problem_01','trajectory.csv'));
t = trajectory(:,1);
a = [pi/4 -pi/6 pi/3] + t.*[2*pi -pi/2 pi];
X = [zeros(size(t)),cumsum([2 1.5 1].*cos(a),2)];
Y = [zeros(size(t)),cumsum([2 1.5 1].*sin(a),2)];
assert(numel(t)==501 && max(abs([X(:,4) Y(:,4)]-trajectory(:,2:3)),[],'all')<1e-10);
x = linspace(0,5,501);
cases = {struct('P',5e4,'M',8e4),struct('P',5e4,'w',5e3),struct('P',5e4,'M',8e4,'w',5e3)};
beam = zeros(3,numel(x));
for j=1:3, beam(j,:)=Defl_tot(70e9,1e-4,5,x,cases{j}); end
assert(max(abs(beam(:,end)-[.440476;.353423;.496280]))<1e-6);
h = [.1 .05]; err = zeros(2);
for j = 1:2
    xx = -5:h(j):5; y = 12*xx.^3-5*xx.^2+3;
    dy = [-3*y(1)+4*y(2)-y(3),y(3:end)-y(1:end-2),3*y(end)-4*y(end-1)+y(end-2)]/(2*h(j));
    delta = abs(dy-(36*xx.^2-10*xx));
    err(:,j) = [max(delta(2:end-1));max(delta([1 end]))];
end
assert(max(abs(err-[.12 .03;.24 .06]),[],'all')<1e-8);
[tt,z] = ode45(@(~,v)[v(2);-5*v(1)],t,[2;0],odeset('RelTol',1e-9,'AbsTol',1e-11));
peakError = max(abs(z(:,1)-2*cos(sqrt(5)*tt)));
assert(peakError < 1.1e-9);
fprintf('501 points, maximum displacement error = %.6g m\n',peakError)
for dark = [false true]
    if dark
        bg='#111B29'; fg='#EFF6FF'; sub='#B5C9E1'; blue='#61B1FF'; orange='#FFAB66'; teal='#43D5BE'; suffix='-dark';
    else
        bg='#F7FAFE'; fg='#112C44'; sub='#456078'; blue='#096CC9'; orange='#BF520A'; teal='#008274'; suffix='';
    end
    f=figure('Visible','off','Units','pixels','Position',[50 50 720 510],...
        'Color',bg,'InvertHardcopy','off','PaperPositionMode','auto','MenuBar','none','ToolBar','none');
    done=onCleanup(@()close(f));
    font='Malgun Gothic';
    if ~ismember(font,listfonts), font='Noto Sans CJK KR'; end
    ax=panel([.128 .155 .81 .665]);
    header('외팔보의 처짐','처짐 (m)');
    plot(ax,x,beam(1,:),'--','Color',teal,'LineWidth',2.8);
    plot(ax,x,beam(2,:),':','Color',orange,'LineWidth',3.5);
    plot(ax,x,beam(3,:),'-','Color',blue,'LineWidth',3);
    axis(ax,[0 5 0 .55]);xticks(ax,0:5);yticks(ax,0:.1:.5);
    xlabel(ax,'고정단에서의 거리 (m)');
    legend(ax,{'P + M','P + w','P + M + w'},'Location','northwest','Box','off','TextColor',fg,'FontSize',16);
    saveplot('beam');
    clf(f);
    ax=panel([.145 .16 .81 .66]);
    header('수치미분 오차','절대오차');
    b=bar(ax,err,.92,'grouped','EdgeColor','none');
    for j=1:2
        cs={blue,teal};b(j).FaceColor=cs{j};
        text(ax,b(j).XEndPoints,b(j).YEndPoints+.012,compose('%.2f',err(:,j)),...
            'HorizontalAlignment','center','Color',fg,'FontSize',17,'FontWeight','bold');
    end
    axis(ax,[.45 2.55 0 .31]);yticks(ax,0:.1:.3);xticks(ax,1:2);xticklabels(ax,{'내부 점','양 끝점'});
    ax.XGrid='off';
    legend(ax,{'h = 0.10','h = 0.05'},'Location','northwest','Box','off','FontSize',16,'TextColor',fg);
    saveplot('difference');
    clf(f);
    header('질량–스프링 자유진동','시간 (s)');
    series={z(:,1),z(:,2),-5*z(:,1)}; labs={'변위 (m)','속도 (m/s)','가속도 (m/s²)'}; lims=[2 5 10]; cs={blue,orange,teal};
    for j=1:3
        ax=panel([.302 .635-(j-1)*.26 .642 .207]);
        yline(ax,0,'Color',sub,'Alpha',.45);
        plot(ax,tt,series{j},'LineWidth',2.6,'Color',cs{j});
        lim=lims(j); xlim(ax,[0 5]);ylim(ax,[-lim lim]*1.1);
        yticks(ax,[-lim 0 lim]);xticks(ax,0:5);
        if j<3,xticklabels(ax,{});end
        text(ax,-.394,.5,labs{j},'Units','normalized','Color',fg,'FontName',font,'FontSize',14,'FontWeight','bold');
    end
    saveplot('spring');
    clf(f);
    ax=panel([.105 .125 .57 .74]); axis(ax,'equal');axis(ax,[-4.8 4.8 -4.8 4.8]);
    xticks(ax,-4:2:4);yticks(ax,-4:2:4);
    header('3링크 로봇팔','위치 (m)');
    plot(ax,X(:,4),Y(:,4),'--','Color',sub,'LineWidth',1.1);
    trace=plot(ax,nan,nan,'Color',teal,'LineWidth',2.6);
    links=plot(ax,nan,nan,'-o','Color',blue,'LineWidth',6,'MarkerSize',10,'MarkerFaceColor',bg);
    tip=plot(ax,nan,nan,'o','MarkerSize',14,'MarkerFaceColor',orange,'MarkerEdgeColor',bg,'LineWidth',2);
    time=note([.702 .515 .297 .12],'0.00 s',20,fg);
    note([.702 .39 .29 .12],'끝점 궤적',16,teal);
    note([.702 .27 .29 .12],'시간 0–5 s',14,sub);
    filename=fullfile(out,['arm' suffix '.gif']);
    for k=1:5:numel(t)
        set(trace,'XData',X(1:k,4),'YData',Y(1:k,4));
        set(links,'XData',X(k,:),'YData',Y(k,:));
        set(tip,'XData',X(k,4),'YData',Y(k,4));
        time.String=sprintf('%.2f s',t(k));
        drawnow;
        rgb=print(f,'-RGBImage','-r96');
        [idx,map]=rgb2ind(rgb,256,'nodither');
        if k==1
            imwrite(idx,map,filename,'gif','LoopCount',inf,'DelayTime',.05);
        else
            imwrite(idx,map,filename,'gif','WriteMode','append','DelayTime',.05);
        end
    end
    assert(numel(imfinfo(filename))==101)
    clear done
end
    function ax=panel(pos)
        ax=axes(f,'Position',pos,'Color',bg,'XColor',sub,'YColor',sub,'Box','off',...
            'FontName',font,'FontSize',15,'GridAlpha',.18,'GridColor',sub,'TickLength',[0 0]);
        hold(ax,'on');grid(ax,'on');
    end
    function a=note(pos,msg,sz,col)
        a=annotation(f,'textbox',pos,'String',msg,'LineStyle','none','Color',col,...
            'FontSize',sz,'FontName',font,'FontWeight','bold','VerticalAlignment','middle','Margin',0,'Interpreter','none');
    end
    function header(msg,unit)
        note([.049 .86 .745 .14],msg,21,fg);
        u=note([.69 .86 .26 .14],unit,15,sub);u.HorizontalAlignment='right';
    end
    function saveplot(name)
        drawnow;
        print(f,fullfile(out,[name suffix '.png']),'-dpng','-r180');
    end
end
