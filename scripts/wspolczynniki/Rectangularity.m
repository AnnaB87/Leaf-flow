function r = Rectangularity(im)
    S = sum(sum(im));
    L = sum(sum(bwmorph(im,'remove')));
end