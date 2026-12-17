% 在项目根目录执行 run('Report/reproduce.m')，复现实验数据并生成中文插图。
root = fileparts(fileparts(mfilename('fullpath')));
cd(root);
addpath(fullfile(root,'code'));
out = fullfile(root,'Report');
Taska; close(gcf);
Taskb; close(gcf);
P = params_advanced();
[r,v] = calc(generateSig(20,0.2,P),P); outputResults(r,v); close(gcf);
R = [2;2]; Vr = [-0.2;0.2];
[r,v] = calc(generateSig(R,Vr,P),P); outputResults(r,v); close(gcf);
% 使用固定输入，跳过交互式脚本的参数对话框。
src = fileread(fullfile(root,'code','Taskd2D.m'));
eval(src(strfind(src,'IF = generateSig'):end));
set(gcf,'Position',[100 100 750 310]);
cnFont = 'Microsoft YaHei';
set(gca,'FontName',cnFont,'FontSize',12);
xlabel('径向速度 (m/s)','FontName',cnFont);
ylabel('距离 (m)','FontName',cnFont);
cb = colorbar;
cb.Label.String = '相对幅度 (dB)';
cb.Label.FontName = cnFont;
exportgraphics(gcf,fullfile(out,'rd.png'),'Resolution',200); close(gcf);
P.Na=16; t=(0:16:P.Nd-1)*P.Tc;
IF=generateSigE([20;20],[.5;-.4],[.3;-.2],[-20;30],t,P);
[r,vr,vt,a]=calcE(IF,t,2,P); disp([r vr vt a]); close(gcf);
Taskf;
set(gcf,'Position',[100 100 820 490]);
ax1 = subplot(2,1,1);
set(ax1,'FontName',cnFont,'FontSize',12);
ylim([15 47]); xlim([min(t) max(t)]);
title('背景归一化距离谱与目标轨迹','FontName',cnFont);
ylabel('距离 (m)','FontName',cnFont);
cb = colorbar;
cb.Label.String = '得分';
cb.Label.FontName = cnFont;
ax2 = subplot(2,1,2);
set(ax2,'FontName',cnFont,'FontSize',12);
xlim([min(t) max(t)]);
xlabel('时间 (s)','FontName',cnFont);
ylabel('径向速度 (m/s)','FontName',cnFont);
drawnow;
ax2.Position([1 3]) = ax1.Position([1 3]);
exportgraphics(gcf,fullfile(out,'track.png'),'Resolution',200);
disp([t(1) t(end) r(1) r(end) mean(v)]); close(gcf);
% 独立核验两组数据在跨周期平均后的主峰。
for X = {x1,x2}
    Y = fft(reshape(X{1},1024,128),[],1);
    Y = Y(1:512,:);
    [~,ix] = max(mean(abs(Y),2));
    [~,iv] = max(abs(fftshift(fft(Y(ix,:)))));
    [~,pk] = findpeaks(abs(Y(:,1)),'MinPeakProminence',.05*max(abs(Y(:,1))));
    disp([numel(pk),ix-1,(iv-65)*3e8/(2*77e9*128*8e-6)]);
end
