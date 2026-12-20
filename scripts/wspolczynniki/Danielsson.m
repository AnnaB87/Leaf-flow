function Rd = Danielsson(im)
    S = sum(sum(im));
    im = 1-im;
    im = double(bwdist(im));
    Rd = S^3 / sum(sum(im))^2;
end

