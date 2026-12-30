% 液滴边缘曲线捕获。逐帧显示水相密度场及由密度阈值提取的界面。
clc
clear
close all
for I = 1:35
    load(['time_', num2str(I*1000)])
    figure(1);   
    subplot(2,1,1)
    imagesc(rho_water_taichi');
    axis equal;
    clim([0, 8.35])
    axis off;
    title_name = strcat("Density of water,Time = ",num2str(I*1000/50000),"ms");
    title(title_name);
    set(gca,'FontName','Times New Roman','fontsize',16);


    xy_set = zeros(20,2);
    i = 0;
    for x = 1:701
        for y = 1:300
            % 密度区间过宽会选入更多非界面点，过窄则可能使曲线断开。
            if rho_water_taichi(x,y) > 6 && rho_water_taichi(x,y) < 7
                i = i+1;
                xy_set(i,1) = x;
                xy_set(i,2) = y;
            end
        end
    end
    
    % 从首个候选点出发，每次连接最近的未访问点。
    [xnew,ynew] = Fun_ReSort(xy_set(:,1),xy_set(:,2));
    subplot(2,1,2)
    % 排序在剩余一个候选点时停止，末位仍为预分配的零值。
    plot(xnew(1:end-1),ynew(1:end-1),'r--')
    axis equal
    xlim([1, 701])
    ylim([1, 300])
    title_name = strcat("Interface of water,Time = ",num2str(I*1000/50000),"ms");
    title(title_name);
    set(gca,'FontName','Times New Roman','fontsize',16);
end
function [xnew,ynew] = Fun_ReSort(x,y)
xnew = zeros(size(x));
ynew = zeros(size(y));
p = [x(1) y(1)];
Ind = 2:length(x);  
ii = 1;
xnew(ii) = p(1);
ynew(ii) = p(2);
while length(Ind) > 1
    [~,ind] = min( (p(1)-x(Ind)).^2 + (p(2)-y(Ind)).^2  );
    p = [x(Ind(ind)) y(Ind(ind))]; 
    Ind = setdiff(Ind,Ind(ind));    
    ii = ii+1;
    xnew(ii) = p(1);
    ynew(ii) = p(2);
end
end