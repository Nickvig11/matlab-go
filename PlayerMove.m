function [board, passed, pointsgained, turnlength, move_log, saved] = PlayerMove(player, board, White_points, Black_points, White_turn_lengths, Black_turn_lengths, move_log)


% (See above function declaration line) <SM:PDF_DEF_IN> & <SM:PDF_DEF_OUT>

passed = false;
saved = false;
move = false;
pointsgained = 0;

A = 'A':'Z';

if player == 1
    opponent = 2;
elseif player == 2
    opponent = 1;
end

tic

validchoice = 0;
while validchoice == 0
    DrawBoard(board, White_points, Black_points, White_turn_lengths, Black_turn_lengths, move_log)
    if player == 1
        fprintf("White's Move.\n")
    else
        fprintf("Black's Move.\n")
    end
    selection = input("What would you like to do? (M - Move, P - Pass, R - Rotate Board, S - Save Game and Exit)\n", "s");
    selection = upper(selection);
    if selection ~= "M" && selection ~= "P" && selection ~= "R" && selection ~= "S"
        fprintf("INPUT ERROR: Selection must be 'M', 'P', 'R', or 'S'.\n")
        pause(3);
    elseif selection == "M"
        move = true;
        validchoice = 1;
    elseif selection == "P"
        passed = true;
        if player == 1
            move_log(end+1) = "(" + char(9774) + ")" + " White passes.";
        elseif player == 2
            move_log(end+1) = "(" + char(9774) + ")" + " Black passes.";
        end
        validchoice = 1;
    elseif selection == "S"
        saved = true;
        validchoice = 1;
    elseif selection == "R"
        board = rot90(board); %<SM:NEWFUN>
        if player == 1
            move_log(end+1) = "(" + char(10559) + ")" + " White rotates the board 90 degrees.";
        elseif player == 2
            move_log(end+1) = "(" + char(10559) + ")" + " Black rotates the board 90 degrees.";
        end
    end
    clc
end

if move %<SM:NEST>
    DrawBoard(board, White_points, Black_points, White_turn_lengths, Black_turn_lengths, move_log)
    validchoice = 0;
    while validchoice == 0
        if player == 1
            fprintf("White's Move.\n")
        else
            fprintf("Black's Move.\n")
        end
        rowselection = input("Row (Number): ");
        lettercheck = false;
        while lettercheck == false
            columnselection = input("Column: (Letter): ", "s");
            columnselection = upper(columnselection);
            if columnselection == "I"
                lettercheck = true;
            elseif isnan(str2double(columnselection)) == false
                fprintf("INPUT ERROR: Column selection must be a letter!\n")
            else
                lettercheck = true;
            end
        end
   
        for I = 1:length(A)
            if columnselection == A(I)
                columnselection_numeric = I;
            end
        end

        if rowselection < 0 || rowselection > length(board)
            fprintf("INPUT ERROR: Row selection is outside of acceptable bounds.\n")
        elseif columnselection_numeric < 0 || columnselection_numeric > length(board)
            fprintf("INPUT ERROR: Column selection is outside of acceptable bounds.\n")
        elseif board(rowselection, columnselection_numeric) ~= 0
            fprintf("INPUT ERROR: You cannot place a stone on an occupied intersection.\n")
        else
            boardtest = board;
            boardtest(rowselection, columnselection_numeric) = player;
            opponentpointsgained = CaptureSequence(boardtest, player);
            potentialpointsgained = CaptureSequence(boardtest, opponent);
            if opponentpointsgained > potentialpointsgained
                fprintf("ILLEGAL MOVE: You cannot intentionally sacrifice pieces without gain!\n")
            else
                board(rowselection, columnselection_numeric) = player;
                [pointsgained, board] = CaptureSequence(board, opponent);
                if player == 1
                    move_log(end+1) = "(" + char(9735) + ")" + " White plays at row " + rowselection + ", column " + columnselection + ".";
                    if pointsgained > 0
                        move_log(end+1) = "(" + char(9876) + ")" + " White captures " + pointsgained + " Black stones.";
                    end
                elseif player == 2
                    move_log(end+1) = "(" + char(9735) + ")" + " Black plays at row " + rowselection + ", column " + columnselection + ".";
                    if pointsgained > 0
                        move_log(end+1) = "(" + char(9876) + ")" + " Black captures " + pointsgained + " White stones.";
                    end
                end
                validchoice = 1;
            end
        end
    end
    clc
end

turnlength = toc;