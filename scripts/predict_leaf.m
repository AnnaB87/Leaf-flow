% klasyfikuje pojedynczy obraz liścia
%   imgOrPath - ścieżka do pliku lub macierz obrazu
%   modelPath - opcjonalna ścieżka
%   predLabel - przewidywana klasa
%   probs - wektor prawdopodobieństwa wyjść sieci
%   classNames - lista klas

function [predLabel, probs, classNames] = predict_leaf(imgOrPath, modelPath)
    projectRoot = add_project_paths();

    if nargin < 2 || isempty(modelPath)
        modelPath = fullfile(projectRoot, "models", "leaf_classifier.mat");
    end

    % wczytywanie wytrenowanej sieci
    S = load(modelPath, "net", "classNames", "mu", "sigma");

    if ischar(imgOrPath) || isstring(imgOrPath)
        im = imread(imgOrPath);
    else
        im = imgOrPath;
    end
    
    bim = segment(im);
    x = double(data(bim))';
    x_norm = (x - S.mu) ./ S.sigma;

    probs = S.net(x_norm);
    [~, idx] = max(probs, [], 1);

    classNames = S.classNames;
    predLabel = classNames(idx);
end