function [points, board] = TerritorySequence(board, opponent_piece, player_piece)

points = 0;

[PT, S] = PotentialCaptures(board, 0, opponent_piece, false);

Territory = CaptureAlgorithm(PT, S);

for I = 1:size(Territory, 2)
    if player_piece == 1
        board(Territory(2, I), Territory(1, I)) = 3;
    elseif player_piece == 2
        board(Territory(2, I), Territory(1, I)) = 4;
    end
    points = points + 1;
end