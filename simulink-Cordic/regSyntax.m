persistent counter;
if(isempty(counter))
    counter=fi(0,0,8,1,'OverflowAction','Wrap');
end

xSel=counter;
counter(:)=counter+1;