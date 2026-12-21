function bim = segment(im)

    if isempty(im)
        bim = false(0, 0);
        return;
    end

    im = im2double(im);

    R = im(:,:,1);
    G = im(:,:,2);
    B = im(:,:,3);

    % Indeks zieleni
    ExG = 2*G - R - B;

    % Binaryzacja automatyczna
    bim = imbinarize(ExG);

    % Operacje morfologiczne
    bim = imclose(bim, strel('disk', 5));
    bim = imopen(bim, strel('disk', 3));
    bim = imfill(bim, 'holes');

end