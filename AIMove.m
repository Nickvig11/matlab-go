function [board, passed, pointsgained, turnlength, move_log] = AIMove(board, move_log, intention)

% Initialize Variables & Arrays
validstrategy = false;
passed = false;
valid_moves = [];
potential_gain = [];
row = 0;
column = 0;
A = 'A':'Z';

tic

% Select Strategy
while validstrategy == false
    if length(move_log) > 5
        Strategy = randi(3); %<SM:RANDOM>
    else
        Strategy = 1;
    end

    if Strategy == 1 % Attack: play adjacent to opponent pieces
        [~, potential_moves] = PotentialCaptures(board, 0, 2, false);
        potential_moves = flipud(potential_moves);
    elseif Strategy == 2 % Expand: play adjacent to friendly pieces
        [~, potential_moves] = PotentialCaptures(board, 0, 1, false);
        potential_moves = flipud(potential_moves);
    elseif Strategy == 3 % Explore: play at a random, valid intersection
        [potential_moves, ~] = PotentialCaptures(board, 0, 1, true);
        potential_moves = flipud(potential_moves);
    end

    if isempty(potential_moves) ~= true
        validstrategy = true;
    end
end

% Evaluate potential plays
for I = 1:length(potential_moves)-1
    row_test = potential_moves(1, I);
    column_test = potential_moves(2, I);

    board_test = board;
    if board_test(row_test, column_test) == 0
        board_test(row_test, column_test) = 1;
        opponentpointsgained = CaptureSequence(board_test, 1);
        if opponentpointsgained == 0
            valid_moves(1, end+1) = row_test;
            valid_moves(2, end) = column_test;
            if Strategy == 1
                [pointsgained, ~] = CaptureSequence(board_test, 2);
                potential_gain(1, end+1) = pointsgained;
            end
        end
    end
end


% Select best play
if Strategy == 1
    max_gain = max(potential_gain);
    for I = 1:length(potential_gain)
        if potential_gain(I) == max_gain
            row = valid_moves(1, I);
            column = valid_moves(2, I);
        end
    end
else
    I = randi(size(valid_moves, 2));
    row = valid_moves(1, I);
    column = valid_moves(2, I);
end

% Play the move
if row ~= 0 && column ~= 0
    board(row, column) = 1;
    [pointsgained, board] = CaptureSequence(board, 2);
    if intention == true
        if Strategy == 1
            move_log(end+1) = "(" + char(9735) + ")" + " White attacks at row " + row + ", column " + A(column) + "!";
        elseif Strategy == 2
            move_log(end+1) = "(" + char(9735) + ")" + " White expands at row " + row + ", column " + A(column) + ".";
        elseif Strategy == 3
            move_log(end+1) = "(" + char(9735) + ")" + " White explores at row " + row + ", column " + A(column) + ".";
        end
    else
        move_log(end+1) = "(" + char(9735) + ")" + " White plays at row " + row + ", column " + A(column) + ".";
    end
    if pointsgained > 0
        move_log(end+1) = "(" + char(9876) + ")" + " White captures " + pointsgained + " Black stones.";
    end
else
    move_log(end+1) = "(" + char(9774) + ")" + " White passes.";
    passed = true;
    pointsgained = 0;
end

turnlength = toc;