function c = Compactness(bim)
    L = sum(sum(bwmorph(im,'remove')));
    S = sum(sum(im));
    c = L^2/S;
end