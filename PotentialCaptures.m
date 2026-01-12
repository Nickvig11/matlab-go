function [capture_list, safe_list] = PotentialCaptures(board, eval_piece, safe_piece, AI)
% Evaluates pieces and intersections in order to assign some 'safe' (e.g.,
% the piece to be evaluated is touching a piece that is designated 'safe')
% or 'capture' (e.g., the piece to be evaluates is NOT touching a piece
% that is designated 'safe') designation and create arrays containing the
% coordinates of those pieces. Originally written to only evaluate
% captures, the code has been modified to be capable of evaluating
% territory and AI strategies.
%   - board: the board matrix on which the current piece data is stored
%   - eval_piece: the ID of the pieces that are to be evaluated
%   - safe_piece: the ID of the pieces that trip a 'safe' condition if the
%   eval_piece is touching it
%   - AI: the flag that designates whether the function is being used to
%   evaluate the "explore" strategy of the computer player. (This
%   essentially evaluates all empty spaces to see if they are touching
%   EITHER black or white stones)
%   - capture_list: an array containing the coordinates of stones that are
%   NOT touching 'safe' pieces
%   - safe_list: an array containing the coordinates of stones that ARE
%   touching 'safe' pieces

% Establish empty arrays
capture_list = [];
safe_list = [];

% Evaluate each row and column
for Y = 1:length(board)
    for X = 1:length(board)
        % Evaluate the piece at the coordinate if it is marked to be evaluated
        if board(Y, X) == eval_piece
            safe = false;

            % Check above the piece, if possible
            if (Y > 1)
                if AI
                    if board(Y-1, X) ~= 0
                        safe = true;
                    end
                else
                    if board(Y-1, X) == safe_piece
                        safe = true;
                    end
                end
            end
            
            % Check below the piece, if possible
            if (Y < length(board))
                if AI
                    if board(Y+1, X) ~= 0
                        safe = true;
                    end
                else
                    if board(Y+1, X) == safe_piece
                        safe = true;
                    end
                end
            end
            
            % Check to the left of the piece, if possible
            if (X > 1)
                if AI
                    if board(Y, X-1) ~= 0
                        safe = true;
                    end
                else
                    if board(Y, X-1) == safe_piece
                        safe = true;
                    end
                end
            end
            
            % Check to the right of the piece, if possible
            if (X < length(board))
                if AI
                    if board(Y, X+1) ~= 0
                        safe = true;
                    end
                else
                    if board(Y, X+1) == safe_piece
                        safe = true;
                    end
                end
            end
            
            % Add the piece's coordinates to the appropriate array
            if safe
                safe_list(1, end+1) = X;
                safe_list(2, end) = Y;
            else
                capture_list(1, end+1) = X;
                capture_list(2, end) = Y;
            end
        end
    end
end