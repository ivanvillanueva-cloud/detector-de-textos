%% ENTRENAMIENTO MEJORADO SIN ACENTOS
clear; clc; close all;

%% 1. Cargar corpus
load('corpus_canciones.mat','T');

textos = string(T.Texto);
categorias = string(T.Categoria);
N = numel(textos);
cats3 = strings(size(categorias));
for i = 1:N
    if categorias(i) == "amor"
        cats3(i) = "amor";
    elseif categorias(i) == "alegria"
        cats3(i) = "alegria";
    else
        % tristeza o melancolia -> una sola clase
        cats3(i) = "tristeza_melancolia";
    end
end


%% 2. Limpiar textos + quitar stopwords
for i = 1:N
    t = limpiarTexto(textos(i));
    t = quitarStopwords(t);
    textos(i) = t;
end

%% 3. Construir vocabulario
allWords = [];

for i = 1:N
    w = split(textos(i));
    w(w == "") = [];
    allWords = [allWords; w]; %#ok<AGROW>
end

[uniq, ~, idx] = unique(allWords);
freq = accumarray(idx, 1);

minFreq = 1;
vocab = uniq(freq >= minFreq);
V = numel(vocab);

fprintf("Vocabulario: %d palabras\n", V);

%% 4. Matriz TF-IDF
X = zeros(V, N);

for j = 1:N
    w = split(textos(j));
    w(w == "") = [];
    for k = 1:numel(w)
        ind = find(vocab == w(k));
        if ~isempty(ind)
            X(ind,j) = X(ind,j) + 1;
        end
    end
end

docLen = sum(X,1);
docLen(docLen == 0) = 1;
TF = X ./ docLen;

df = sum(X > 0, 2);
IDF = log((N + 1) ./ (df + 1)) + 1;

Xtfidf = TF .* IDF;

[Xn, ps] = mapstd(Xtfidf);

%% 5. One-hot
Y = zeros(3, N);
for i = 1:N
    switch cats3(i)
        case "amor"
            Y(1,i) = 1;
        case "tristeza_melancolia"
            Y(2,i) = 1;
        case "alegria"
            Y(3,i) = 1;
    end
end

%% 6. Entrenar varias redes
hiddenList = [50 100 150 200 300];
numIntentos = 10;
mejorAcc = 0;

for h = hiddenList
    for intento = 1:numIntentos
        fprintf("Entrenando red h=%d intento=%d...\n", h, intento);

        net = patternnet(h, 'trainscg');
        net.divideParam.trainRatio = 0.7;
        net.divideParam.valRatio   = 0.15;
        net.divideParam.testRatio  = 0.15;

        net.trainParam.epochs = 150000;

        [net, tr] = train(net, Xn, Y);

        salidas = net(Xn);
        [~, pred] = max(salidas);
        [~, real] = max(Y);

        acc = sum(pred == real) / N;

        fprintf("   Exactitud: %.2f%%\n", acc*100);

        if acc > mejorAcc
            mejorAcc = acc;
            mejorNet = net;
            mejorTr = tr;
        end
    end
end

fprintf("\nMEJOR EXACTITUD: %.2f%%\n", mejorAcc*100);

%% 7. Confusion matrix
figure; plotconfusion(Y, mejorNet(Xn));
title("Matriz de confusion");

%% 8. Guardar modelo
net = mejorNet;
tr  = mejorTr;
exactitud = mejorAcc;

save("red_canciones_mejorada.mat","net","vocab","ps","exactitud","tr","IDF");

disp("Modelo guardado.");
