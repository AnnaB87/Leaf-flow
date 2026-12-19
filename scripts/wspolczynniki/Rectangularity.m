function r = Rectangularity(bim)
    S = sum(sum(im));
    L = sum(sum(bwmorph(im,'remove')));
end