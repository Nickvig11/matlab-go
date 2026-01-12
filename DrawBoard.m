function DrawBoard(board, White_points, Black_points, White_turn_lengths, Black_turn_lengths, move_log)

A = 'A':'Z';

% Unicode Character Data
White_Stone = 9675;
White_Territory = 9643;
Black_Stone = 9679;
Black_Territory = 9642;
Empty = 9532;
Spacer = 9472;
HoriBar = 9472;
VertiBar = 9475;
Top_Left = 9484;
Top_Right = 9488;
Bottom_Left = 9492;
Bottom_Right = 9496;

% Check for valid board sizes (should be checked previously in MAIN.m, but
% as a safegaurd)
if length(board) == 9
    S = 9;
elseif length(board) == 13
    S = 13;
elseif length(board) == 19
    S = 19;
elseif length(board) == 21
    S = 21;
else
    fprintf("RUN ERROR: Invalid board size! Valid board sizes are 9, 13, 19, and 21.\n")
end

% Alphabet Coordinates
fprintf("    ")
for I = 1:S %<SM:FOR>
    L = A(I);
    fprintf(" %s", L);
end
fprintf("     White Captures: %d", White_points)
fprintf("\n")

% Top Bar
fprintf("   %s", char(Top_Left));
for I = 1:(2*S) %<SM:FOR>
    fprintf("%s", char(HoriBar));
end
fprintf("%s%s", char(HoriBar), char(Top_Right));
fprintf("   Black Captures: %d", Black_points)
fprintf("\n")

% Body
for R = 1:length(board)
    fprintf("%2d %s%s", R, char(VertiBar), char(Spacer));
    for C = 1:length(board)
        if board(R, C) == 0
            fprintf("%s%s", char(Empty), char(Spacer))
        elseif board(R, C) == 1
            fprintf("%s%s", char(White_Stone), char(Spacer))
        elseif board(R, C) == 2
            fprintf("%s%s", char(Black_Stone), char(Spacer))
        elseif board(R, C) == 3
            fprintf("%s%s", char(White_Territory), char(Spacer))
        elseif board(R, C) == 4
            fprintf("%s%s", char(Black_Territory), char(Spacer))
        end
    end
    fprintf("%s", char(VertiBar));
    if R == 2
        fprintf("   Previous White Turn Length: %.2f seconds", White_turn_lengths)
    elseif R == 3
        fprintf("   Previous Black Turn Length: %.2f seconds", Black_turn_lengths)
    elseif R == 5
        fprintf("   Move Log:")
    elseif R == 6
        fprintf("   |   %s", move_log(end-3))
    elseif R == 7
        fprintf("   |   %s", move_log(end-2))
    elseif R == 8
        fprintf("   |   %s", move_log(end-1))
    elseif R == 9
        fprintf("   |   %s", move_log(end))
    end
    fprintf("\n")
end

% Bottom Bar
fprintf("   %s", char(Bottom_Left));
for I = 1:(2*S)+1
    fprintf("%s", char(HoriBar));
end
fprintf("%s\n", char(Bottom_Right));