function c = Compactness(bim)
    L = sum(sum(bwmorph(bim,'remove')));
    S = sum(sum(bim));
    c = L^2/S;
end