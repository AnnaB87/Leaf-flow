function [result] = data(bim)
    if isempty(bim) || ~any(bim(:))
        result = [];
        return;
    end

    stats = regionprops(bim, 'Area', 'Perimeter', 'MajorAxisLength', ...
    'MinorAxisLength', 'Solidity', 'Eccentricity', 'Circularity', 'BoundingBox');

    if isempty(stats)
        result = [];
        return;
    end

    A = stats.Area;                 % Pole powierzchni
    P = stats.Perimeter;            % Obwód
    L = stats.MajorAxisLength;      % Długość (oś główna dopasowanej elipsy)
    W = stats.MinorAxisLength;      % Szerokość (oś poprzeczna)

    result = [
        BlairBliss(bim), ... 
        Danielsson(bim), ... 
        Feret(bim), ... 
        Shape(bim), ... 
        L/W, A/L/W, ... 
        stats.Eccentricity... 
        sum(sum(bwmorph(bim,'remove'))) / pi  
    ];

end