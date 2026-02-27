% 




% 1.  Considerando una frequenza di campionamento pari a 8000 Hz e create 
% un segnale di test che sia la somma di tre sinusoidi con frequenze a 500, 
% 1250 e 2000 Hz rispettivamente. La durata del segnale deve essere pari a 
% 500 ms.
% -------------------------------------------------------------------------

Fs = 8000;   % Frequenza di campionamento     (campioni/s)
Ds = 0.5;    % Durata del segnale in secondi  (s)
D = Fs * Ds; % Numero di campioni del segnale

f = [500, 1250, 2000];  % frequenze delle 3 sinusoidi
t = 1:D;              % range di campioni

x1 = cos(2*pi * f(1)/Fs * t); 
x2 = cos(2*pi * f(2)/Fs * t);  
x3 = cos(2*pi * f(3)/Fs * t);

x = x1 + x2 + x3;   % segnale richiesto
% -------------------------------------------------------------------------




% 2.  Visualizzate le tre sinusoidi su tre grafici differenti, ma nella 
% stessa figura. La prima sinusoide dovrà avere la linea tratteggiata, la 
% seconda dovrà essere verde, mentre la terza dovrà avere una linea spessa 
% 2pt.
% -------------------------------------------------------------------------

figure

subplot(3,1,1)
plot(x1, "--")
title("Sinusoide " + f(1) + " Hz")
xlabel("Campioni")
ylabel("Ampiezza")

subplot(3,1,2)
plot(x2, "g")
title("Sinusoide " + f(2) + " Hz")
xlabel("Campioni")
ylabel("Ampiezza")

subplot(3,1,3)
plot(x3, "LineWidth", 2)
title("Sinusoide " + f(3) + " Hz")
xlabel("Campioni")
ylabel("Ampiezza")

% -------------------------------------------------------------------------




% 3.  Progettate un filtro di Butterworth passa-basso del quarto ordine con 
% frequenza di taglio a 1000 Hz.
% -------------------------------------------------------------------------

ft = 1000;
Wn = ft / (Fs/2);   % La funzione butter accetta frequenze normalizzate
                    % qui tra 0 e 1        (simmetrica era tra -1/2 e 1/2) 
                    
                    % ft:   frequenza di taglio
                   
                    % Fs/2: Se Fs è la frequenza di campionamento, Fs/2
                    %       è la frequenza massima che il segnale può
                    %       assumere (in modo da non generare aliasing)
                    
                    % Dato che ft non potra essere maggiore di Fs/2p
                    % per la motivazione spiegata sopra, Wn è una
                    % quantita che varia tra 0 e 1, quindi ft è la
                    % frequenza di taglio espressa in forma normalizzata

[b, a] = butter(4, Wn);

% -------------------------------------------------------------------------




% 4.  Applicate il filtro al segnale che avete generato al punto 1.
% -------------------------------------------------------------------------

x_filtered = filter(b, a, x);

% -------------------------------------------------------------------------




% 5.  Visualizzate sulla stessa figura, ma grafici separati, il segnale 
% originale e quello filtrato, dando - come di consueto - ai grafici un 
% titolo ed il nome agli assi. Il tempo deve essere visualizzato in 
% secondi.
% -------------------------------------------------------------------------

figure;

% Ds è la durata in secondi del segnale originale
ts = linspace(0, Ds, numel(x));

% Segnale originale
subplot(2,1,1)
plot(ts, x)
title('Segnale originale')
xlabel('Tempo (s)')
ylabel('Ampiezza')

% Segnale filtrato
subplot(2,1,2)
plot(ts, x_filtered)
title('Segnale filtrato (Butterworth)')
xlabel('Tempo (s)')
ylabel('Ampiezza')

% -------------------------------------------------------------------------




% 6.  Considerando quanto visto rispetto alle equivalenze nella descrizione 
% dei sistemi digitali, programmativamente sfruttate la conoscenza dei 
% coefficienti b ed a per scrivere a schermo (command window) l'equazione 
% alle differenze corrispondete al filtro applicato.
% -------------------------------------------------------------------------

fprintf('y(n) = ');

for i = 1:length(b)
    if i == 1
        fprintf('%.4f x(n) ', b(i));
    else
        fprintf('+ %.4f x(n-%d) ', b(i), i-1);
    end
end

% si poteva usare ancora "i" ma cosi è più chiaro
for j = 2:length(a)
    fprintf('- %.4f y(n-%d) ', a(j), j-1);
end

fprintf('\n');
% -------------------------------------------------------------------------




% 7.  Visualizzate i poli e gli zeri del filtro creato e salvate l'immagine 
% (attraverso un'istruzione).
% -------------------------------------------------------------------------

figure;
zplane(b,a)
grid on
title('Poli e zeri del filtro (Butterworth)');

saveas(gcf, 'poli_zeri_butterworth.png');

% -------------------------------------------------------------------------




% 8.  Visualizzate la risposta in frequenza del filtro e salvate anche 
% questa immagine in un file a parte.
% -------------------------------------------------------------------------

[H, omega] = freqz(b,a);   
% H è la risposta in frequenza, omega sono
% le frequenze tra 0 e pi (in questo modo
% vengono selezionati i valori di z che
% appartengono alla semicirconferenza unitaria
% superiore, quindi solo le frequenze positive.
% Se considerassimo la semicirconferenza inferiore 
% avremmo le frequenze da 0 a -pi

freq_norm = omega/(2*pi);        
% Sono le frequenze normalizzate (da 0 a 1/2 nello spettro positivo) e 
% se le moltiplicassimo per Fs troveremmo le frequenze di partenza

freq = freq_norm * Fs;

figure;

plot(freq, abs(H));
%plot(freq, angle(H));

title("Risposta in frequenza del filtro");

xlabel('Frequenza [cicli/s]');
ylabel('Ampiezza');

saveas(gcf, 'risposta_in_frequenza_filtro.png');

% -------------------------------------------------------------------------




% 9.  Calcolate la trasformata di Fourier del segnale originale e di quello 
% filtrato, visualizzate in un'unica figura, stesso grafico il modulo della 
% trasformata. Salvate questa immagine in un file, sempre attraverso 
% istruzioni a codice.
% -------------------------------------------------------------------------

freqs = linspace(-0.5, 0.5, numel(x)) * Fs;

X =          fftshift(fft(x));
X_filtered = fftshift(fft(x_filtered));

figure;

X_abs = abs(X)/numel(x);
% modulo della trasformata di x (ampiezza normalizzata)

subplot(2,1,1);  
plot(freqs, X_abs);
title('Spettro del segnale originale');
xlabel('Frequenza [cicli/s]');
ylabel('Ampiezza');

X_filtered_abs = abs(X_filtered)/numel(x);
% modulo della trasformata di x_filtered (ampiezza normalizzata)

subplot(2,1,2);  
plot(freqs, X_filtered_abs);
title('Spettro del segnale filtrato');
xlabel('Frequenza [cicli/s]');
ylabel('Ampiezza');

save("modulo_trasformate.mat", "freqs", "X_abs", "X_filtered_abs");
saveas(gcf, 'spettro_segnali.png');

% -------------------------------------------------------------------------




% 10. Aggiungete al segnale filtrato del rumore bianco a vostra discrezione 
% e visualizzate in un unico grafico il segnale filtrato e quello con 
% l'aggiunta di rumore bianco. Il segnale filtrato deve essere visualizzato 
% in blu, mentre quello con rumore bianco in rosso. Aggiungete la legenda e 
% date un nome agli assi. Salvate il segnale con rumore bianco in un file 
% .mat.
% -------------------------------------------------------------------------

avg = 0;
dev_std = 0.1;

noise = avg + dev_std * randn(size(x)); 
% campione di "size(x)" numeri causali con media "avg" e deviazione
% standard "dev_std"  (cioè noise è variabile aleatoria normale (0, 0.01))

x_filtered_noise = x_filtered + noise;

figure;

subplot(2,1,1);        
plot(x_filtered, 'b');           
title("Segnale filtrato");
xlabel("Campioni");
ylabel("Ampiezza");
grid on;

subplot(2,1,2);       
plot(x_filtered_noise, 'r');    
title("Segnale filtrato disturbato");
xlabel("Campioni");
ylabel("Ampiezza");
grid on;

% -------------------------------------------------------------------------




% Consegnate: il codice per raggiungere i risultati di cui sopra, i file 
% contenenti il grafico di poli e zeri, la risposta in frequenza, i moduli 
% delle trasformate, il file .mat di cui all'ultimo punto.


