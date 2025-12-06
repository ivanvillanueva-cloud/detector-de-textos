%% CLASIFICAR FRASE Y ENVIAR RESULTADO A ARDUINO
clear; clc;

% Cargar modelo entrenado
load('red_canciones_mejorada.mat','net','vocab','ps','IDF');

% Cambia "COM3" por el puerto que use tu Arduino
puerto = serialport("COM11", 9600);

etiquetas = {'amor','tristeza','melancolia','alegria'};

disp('Escribe frases para clasificar. ENTER vacio = salir.');

while true
    frase = input('Frase: ','s');
    if isempty(frase)
        break;
    end

    % 1. Preprocesamiento
    t = limpiarTexto(string(frase));
    t = quitarStopwords(t);

    % 2. Vector TF-IDF segun el vocabulario
    V = numel(vocab);
    xcount = zeros(V,1);

    palabras = split(t);
    palabras(palabras=="") = [];

    for k = 1:numel(palabras)
        ind = find(vocab == palabras(k));
        if ~isempty(ind)
            xcount(ind) = xcount(ind) + 1;
        end
    end

    if sum(xcount) == 0
        disp('No se encontraron palabras del vocabulario en la frase.');
        continue;
    end

    TF = xcount / sum(xcount);
    TFIDF = TF .* IDF;

    % 3. Normalizar igual que en el entrenamiento
    xnorm = mapstd('apply', TFIDF, ps);

    % 4. Pasar por la red
    y = net(xnorm);
    [~, idx] = max(y);

    fprintf('Sentimiento detectado: %s\n', etiquetas{idx});
    fprintf('Salidas de la red:\n');
    for i = 1:numel(etiquetas)
        fprintf('  %10s: %.3f\n', etiquetas{i}, y(i));
    end

    % 5. Enviar numero de clase a Arduino (1..4)
    write(puerto, uint8(idx), "uint8");
    disp('Numero enviado a Arduino.');
    fprintf('\n');
end

clear puerto;
disp('Fin de clasificacion.');
