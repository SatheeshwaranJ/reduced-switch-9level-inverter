function y = fcn(u)

sine = u(1);
%Variables  of + carriers
c1 = u(2);
c2 = u(3);
c3 = u(4);
c4 = u(5);

n1 = u(6);
n2 = u(7);
n3 = u(8);
n4 = u(9);

s1 = 0;
s2 = 0;
s3 = 0;
s4 = 0;
s5 = 0;

% 0 - 100v
if (sine >= 0 && sine < 1)
    if (sine >= c1)
        s1=1;
    end
end
%100 - 200
if (sine >= 1 && sine < 2)
    if (sine >= c2)
        s1=1;s3=1;s4=1;s5=1;
    else
         s1=1;
    end
end
%200 - 300
if (sine >= 2 && sine < 3)
    if (sine >= c3)
        s1=1;s3=1;
    else
        s1=1;s3=1;s4=1;s5=1;
    end
end
%300 - 400
if (sine >= 3 && sine <= 4)
    if (sine >= c4)
        s1=1;s3=1;s5=1;
    else
        s1=1;s3=1;
    end
end

%0 : -100
if (sine < 0 && sine >= -1)
    if (sine <= n1)
        s2=1;s3=1;s4=1;s5=1;
    end
end
% -100 : -200
if (sine < -1 && sine >= -2)
    if (sine <= n2)
        s2=1;
    else
         s2=1;s3=1;s4=1;s5=1;
    end
end
% -200 : -300
if (sine < -2 && sine >= -3)
    if (sine <= n3)
        s2=1;s4=1;s5=1;
    else
          s2=1;
    end
end
% -300 : -400
if (sine < -3 && sine >= -4)
    if (sine <= n4)
        s2=1;s4=1;
    else
        s2=1;s4=1;s5=1;
    end
end

y = [s1; s2; s3; s4; s5];