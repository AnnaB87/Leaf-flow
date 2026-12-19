% zmienia wektor etykiet na macierz one-hot
%   Y - wektor etykiet
%   classNames - lista klas
%   T - macierz binarna

function T = fullfunction_onehot(Y, classNames)
    numClasses = numel(classNames);
    N = numel(Y);
    T = zeros(numClasses, N);
    for i = 1 : N
        idx = find(classNames == Y(i), 1);
        T(idx, i) = 1;
    end
end