function Captures = CaptureAlgorithm(PC, S)

Captures = [];

while isempty(PC) == false 

    Q = PC(:, 1);

    C = 1;

    D = [];

    while isempty(Q) == false 

        E = Q(:, 1);

        Q(:, 1) = [];

        x = E(1, 1);
        y = E(2, 1);
        
        above = [x; y-1];
        below = [x; y+1];
        right = [x+1; y];
        left = [x-1; y];

        if CoordinateIsMember(above, S)
            C = 0;
        elseif CoordinateIsMember(above, PC)
            if (CoordinateIsMember(above, Q) == false)
                if (CoordinateIsMember(above, D) == false)
                    Q(:, end+1) = above;
                end
            end
        end
        
        if CoordinateIsMember(below, S)
            C = 0;
        elseif CoordinateIsMember(below, PC)
            if (CoordinateIsMember(below, Q) == false)
                if (CoordinateIsMember(below, D) == false)
                    Q(:, end+1) = below;
                end
            end
        end
        
        if CoordinateIsMember(right, S)
            C = 0;
        elseif CoordinateIsMember(right, PC)
            if (CoordinateIsMember(right, Q) == false)
                if (CoordinateIsMember(right, D) == false)
                    Q(:, end+1) = right;
                end
            end
        end
        
        if CoordinateIsMember(left, S)
            C = 0;
        elseif CoordinateIsMember(left, PC)
            if (CoordinateIsMember(left, Q) == false)
                if (CoordinateIsMember(left, D) == false)
                    Q(:, end+1) = left;
                end
            end
        end
        D(:, end+1) = E;
    end
    
    NewPC = [];
    
    for I = 1:size(PC, 2)
        if CoordinateIsMember(PC(:, I), D) == false
            NewPC(:, end+1) = PC(:, I);
        end
    end
    
    PC = NewPC;
    
    if C == 1
        for I = 1:size(D, 2)
            Captures(:, end+1) = D(:, I); %<SM:ARRAY>
        end
    end
end