function [bim] = segment(im)
        bim = ~imbinarize(im(:,:,2)) & ~imbinarize(im(:,:,1));
        bim = imclose(bim, ones(10));
        bim = imopen(bim, ones(10));
        bim = imfill(bim, 'holes');
end