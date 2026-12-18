function [result] = data(im)

    bim = ~imbinarize(double(im(2))/255);
    bim = imclose(bim, ones(10));

    result = [AO5RBlairBliss(bim), AO5RCircularityL(bim), AO5RCircularityL(bim)...
        AO5RDanielsson(bim), AO5RFeret(bim), AO5RHaralick(bim), ...
        AO5RMalinowska(bim), AO5RShape(bim)];

end