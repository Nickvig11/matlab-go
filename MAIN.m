clear
clc
close all

% Nicholas Vigneron
% EGR115 Final Project: GO
% Main File

saved = false;

fprintf("Welcome to GO!\n\nGo is an ancient strategy game in which the goal \nis to gain territory and capture your opponent's pieces by surrounding them.")
validchoice = false;
while validchoice == false %<SM:WHILE>
    choice = input("Would you like to know more before you begin playing? (Y/N) ", "s");
    choice = upper(choice);
    if choice == "Y" %<SM:IF>
        validchoice = true;
        clc
        fprintf("According to Wikipedia:\n\n") % From Wikipedia: https://en.wikipedia.org/wiki/Go_(game)
        fprintf("Go is an abstract strategy board game for two players in which the aim is to surround more\n" + ...
            "territory than the opponent. The game was invented in China more than 2,500 years ago\n" + ...
            "and is believed to be the oldest board game continuously played to the present day.\n\n" + ...
            "The playing pieces are called stones. One player uses the White stones and the other Black.\n" + ...
            "The players take turns placing the stones on the vacant intersections (points) on a board.\n" + ...
            "Once placed on the board, stones may not be moved, but stones are removed from\n" + ...
            "the board if the stone (or group of stones) is surrounded by opposing stones on all\n" + ...
            "orthogonally adjacent points.\n\n" + ...
            "The game proceeds until neither player wishes to make another move.\n" + ...
            "When a game concludes, the winner is determined by counting each player's surrounded territory\n" + ...
            "along with captured stones and komi (points added to the score of the player with the White\n" + ...
            "stones as compensation for playing second).")
    elseif choice == "N"
        validchoice = true;
    else
        fprintf("INPUT ERROR: Please enter Y or N.\n")
    end
end

fprintf("\n\n")

% Preferences (Board dimensions, # of players, and komi)
fprintf("Preferences:\n\n")

validchoice = false;
while validchoice == false
    players = input("How many players? [If 1, the computer will play for White] (1 or 2) ");
    if players <= 0 || players > 2 || floor(players) ~= players
        fprintf("INPUT ERROR: Selection must be either 1 or 2!\n")
    else
        validchoice = true;
    end
end

validchoice = false;
while validchoice == false
    komi = input("Would you like to turn on the 'Komi' rule? [This grants White a 6.5-point bonus at the end of the game] (Y/N) ", "s");
    komi = upper(komi);
    if komi ~= "Y" && komi ~= "N"
        fprintf("INPUT ERROR: Selection must be 'Y' or 'N'!\n")
    else
        validchoice = true;
    end
end

if players == 1
    intention = input("Would you like to know the computer player's intentions? [i.e., the move log will use 'attacks' or expands' instead of 'plays'] (Y/N) ", "s");
    intention = upper(intention);
    if intention == "Y"
        intention = true;
    elseif intention == "N"
        intention = false;
    end
end

loadgame = input("Do you have a saved game that you would like to load? (Y/N)", 's');
loadgame = upper(loadgame);

if loadgame == "Y"
    clc
    fprintf("Please select the file containing your board data...\n")
    file = uigetfile(".xlsx");
    game = readcell(file);
    board = cell2mat(game);
    
    clc
    fprintf("Please select the file containing your score data...\n")
    file = uigetfile(".xlsx");
    scores = readcell(file);
    White_points = scores{1};
    Black_points = scores{2};
else
    dim = input("Board Size? (9, 13, 19, or 21) ");
    board = zeros(dim, dim);
    Black_points = 0;
    White_points = 0;
end

clc

% Setting Variables
Game = true;
Turn = 2; % < Sets the first turn of the game to Black
PassCount = 0;
White_turn_lengths = [0];
Black_turn_lengths = [0];
move_log = ["*" "*" "*" "*"]; % < Asterisks create an "empty" log at the beginning of the game

% Main Gameplay Loop
while Game

    % Check for two consecutive player passes (ends the game)
    if PassCount > 1 %<SM:ROP>
        Game = false;
    elseif saved == true
        Game = false;

        % Black turn
    elseif Turn == 2 %<SM:BOP>
        [board, passed, pointsgained, turnlength, move_log, saved] = PlayerMove(Turn, board, White_points, Black_points, White_turn_lengths(end), Black_turn_lengths(end), move_log);
        % Increment black points
        Black_points = Black_points + pointsgained;
        % Store turn length
        Black_turn_lengths(end+1) = turnlength;

        if passed
            PassCount = PassCount + 1;
        else
            PassCount = 0;
        end

        % Change Turn
        Turn = 1;

        % White turn
    else
        % Human player
        if players == 2
            [board, passed, pointsgained, turnlength, move_log, saved] = PlayerMove(Turn, board, White_points, Black_points, White_turn_lengths(end), Black_turn_lengths(end), move_log);
            % AI player
        elseif players == 1
            [board, passed, pointsgained, turnlength, move_log] = AIMove(board, move_log, intention); %<SM:PDF_CALL_IN> %<SM:PDF_CALL_OUT>
        end

        % Increment white points
        White_points = White_points + pointsgained;

        % Store turn length
        White_turn_lengths(end+1) = turnlength;

        % Change Turn
        Turn = 2;

        if passed
            PassCount = PassCount + 1;
        else
            PassCount = 0;
        end
    end
end

if saved
    savedboard = num2cell(board);
    saved_board_name = input("Please enter the name you'd like for your saved game (keep in mind that this will create BOTH a BOARD and SCORE file): ", "s");
    filename = saved_board_name + "_BOARD" + ".xlsx";
    writecell(savedboard, filename) %<SM:FILE_IO>

    savedscores = {White_points, Black_points};
    saved_score_name = saved_board_name + "_SCORES";
    filename = saved_score_name + ".xlsx";
    writecell(savedscores, filename)
else
    % Evaluate territory and store points appropriately
    [White_territory_points, board] = TerritorySequence(board, 2, 1);
    [Black_territory_points, board] = TerritorySequence(board, 1, 2);

    % Draw final game board
    DrawBoard(board, White_points, Black_points, White_turn_lengths(end), Black_turn_lengths(end), move_log)
    fprintf("\nGAME OVER!\n")
    
    if komi == "Y"
        White_total_points = White_points + White_territory_points + 6.5;
    else
        White_total_points = White_points + White_territory_points;
    end

    Black_total_points = Black_points + Black_territory_points;

    plot(1:length(White_turn_lengths), White_turn_lengths)
    hold on
    plot(1:length(Black_turn_lengths), Black_turn_lengths)
    legend("White Moves", "Black Moves")
    title("Turn Length")
end