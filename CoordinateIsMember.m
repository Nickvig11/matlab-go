function output = CoordinateIsMember(search, index)

output = false;

for I = 1:size(index, 2)
    if search(:, 1) == index(:, I)
        output = true;
    end
end