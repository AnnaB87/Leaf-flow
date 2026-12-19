function [result] = data(bim)

    result = [AO5RBlairBliss(bim), AO5RCircularityL(bim), AO5RCircularityL(bim)...
        AO5RDanielsson(bim), AO5RFeret(bim), AO5RHaralick(bim), ...
        AO5RMalinowska(bim), AO5RShape(bim)];

end