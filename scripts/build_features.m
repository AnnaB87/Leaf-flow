% buduje macierz cech i etykiet dla wszystkich obrazów w podfolderach
%   dataDir - ścieżka do folderu głównego z podfolderami klas
%   X - macierz cech
%   Y - wektor etykiet
%   classNames - lista nazw klas
%   skippedFiles - lista plików pominiętych

function [X, Y, classNames, skippedFiles] = build_features(dataDir)
    add_project_paths();
    
    ims = imageDatastore(dataDir, "IncludeSubfolders", ...
        true, "LabelSource", "foldernames");

    classNames = categories(ims.Labels);
    numFiles = numel(ims.Files);

    X_list = [];
    Y_list = [];
    skippedFiles = {};

    for i = 1  :numFiles
        filePath = ims.Files{i};
        label = ims.Labels(i);

        try
            im = imread(filePath);
            bim = segment(im); % maska
            feats = data(bim); % wektor cech

            if numel(feats) == 0 || any(~isfinite(feats))
                skippedFiles{end + 1} = filePath;
                continue;
            end

            X_list = [X_list; double(feats(:)')];
            Y_list = [Y_list; label];
        catch
            skippedFiles{end+1} = filePath;
        end
    end
    
    X = X_list'; % [cechy x próbki]
    Y = Y_list;

end