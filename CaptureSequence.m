function [points, board] = CaptureSequence(board, capture_piece)

% Set points counter to 0 (this variable is what will be ADDED to the
% player's score)
points = 0;

% Evaluate which stones COULD be captured
[PC, S] = PotentialCaptures(board, capture_piece, 0, false);

% Evaluate the captures using the output of the previous function
Captures = CaptureAlgorithm(PC, S);

% From the list of captures, remove those stones and increment points
for I = 1:size(Captures, 2)
    board(Captures(2, I), Captures(1, I)) = 0;
    points = points + 1;
end