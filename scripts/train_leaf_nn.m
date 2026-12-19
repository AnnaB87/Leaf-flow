rng(42);

projectRoot = add_project_paths();
dataDir = fullfile(projectRoot, "data");
featuresDir = fullfile(projectRoot, "features");
modelsDir = fullfile(projectRoot, "models");
modelPath = fullfile(modelsDir, "leaf_classifier.mat");

[X, Y, classNames, skippedFiles] = build_features(dataDir); 
fprintf('Files skipped: %d\n', numel(skippedFiles));

numClasses = numel(classNames);
T = fullfunction_onehot(Y, classNames);

% podział 70/15/15
trainIdx = [];
valIdx = [];
testIdx = [];

for i = 1:numClasses
    idx = find(Y == classNames(i));
    idx = idx(randperm(numel(idx))); % losowa kolejność w klasie

    n = numel(idx);
    nTrain = floor(0.70 * n);
    nVal = floor(0.15 * n);

    trainIdx = [trainIdx; idx(1:nTrain)];
    valIdx = [valIdx; idx(nTrain + 1 : nTrain + nVal)];
    testIdx = [testIdx; idx(nTrain + nVal + 1 : end)];
end

% standaryzacja na zbiorze treningowym
mu = mean(X(:, trainIdx), 2);
sigma = std(X(:, trainIdx), 0, 2);
sigma(sigma == 0) = 1;
X_norm = (X - mu) ./ sigma;

% trening sieci dla 8 klas
net = patternnet([24, 12]);
net.divideFcn = 'divideind';
net.divideParam.trainInd = trainIdx;
net.divideParam.valInd = valIdx;
net.divideParam.testInd = testIdx;

[net, tr] = train(net, X_norm, T);

% ewaluacja na zbiorze testowym
Y_pred_scores = net(X_norm(:, testIdx));
[~, predictedIdx] = max(Y_pred_scores, [], 1);
Y_pred = categorical(classNames(predictedIdx), classNames);
Y_test = Y(testIdx);

acc = mean(Y_pred == Y_test) * 100;
fprintf('Accuracy (test): %.2f%%\n', acc);

% macierz pomyłek
figure;
confusionchart(Y_test, Y_pred);
title(sprintf('Mistakes matrix - test (%.2f%%)', acc));

% zapis modelu oraz parametrów normalizacji dla GUI
if ~exist(modelsDir, 'dir')
    mkdir(modelsDir);
end
save(modelPath, "net", "classNames", "mu", "sigma", "tr");
fprintf('Saved model: %s\n', modelPath);