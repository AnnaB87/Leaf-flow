function Rm = Malinowska(im)
L = sum(sum(bwmorph(im,'remove')));
S = sum(sum(im));
Rm = L / sqrt(4*pi*S)-1;
end

