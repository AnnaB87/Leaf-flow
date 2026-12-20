function [result] = data(bim)
    stats = regionprops(bim, 'Area', 'Perimeter', 'MajorAxisLength', ...
    'MinorAxisLength', 'Solidity', 'Eccentricity', 'Circularity', 'BoundingBox');

    A = stats.Area;                 % Pole powierzchni
    P = stats.Perimeter;            % Obwód
    L = stats.MajorAxisLength;      % Długość (oś główna dopasowanej elipsy)
    W = stats.MinorAxisLength;      % Szerokość (oś poprzeczna)

    result = [AO5RBlairBliss(bim), ...
        AO5RDanielsson(bim), AO5RFeret(bim), AO5RHaralick(bim), ...
        AO5RMalinowska(bim), AO5RShape(bim), ...
        L/W, A/L/W, stats.Eccentricity...
        sum(sum(bwmorph(bim,'remove'))) / pi 
];

end