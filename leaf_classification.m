im = double(imread('lisc.jpg'))/255;

bim_r = imbinarize(im(:,:,1));

nn = feedforwardnet([15,8,3]);