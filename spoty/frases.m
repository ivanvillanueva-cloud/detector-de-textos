%% CORPUS DE CANCIONES PARA ANALISIS DE SENTIMIENTOS  
% Version sin acentos para evitar errores UTF en MATLAB

canciones = {
%% ================== MAESTRO - AMOR (Palabras clave: Forever, Soul, Marry, Angel) ==================
    'amor','My Girl','The Temptations','I have got sunshine on a cloudy day, when it is cold outside I have got the month of May, I guess you would say what can make me feel this way, my girl, talking about my girl';
    'amor','Crazy in Love','Beyonce','I look and stare so deep in your eyes, I touch on you more and more every time, when you leave I am begging you not to go, call your name two or three times in a row, such a funny thing for me to try to explain';
    'amor','I Dont Want to Miss a Thing','Aerosmith','I could stay awake just to hear you breathing, watch you smile while you are sleeping, while you are far away and dreaming, I could spend my life in this sweet surrender, I could stay lost in this moment forever';
    'amor','God Only Knows','The Beach Boys','God only knows what I would be without you, if you should ever leave me, though life would still go on believe me, the world could show nothing to me, so what good would living do me';
    'amor','Make You Feel My Love','Adele','I could make you happy, make your dreams come true, nothing that I would not do, go to the ends of the Earth for you, to make you feel my love';
    'amor','Your Song','Elton John','I hope you do not mind that I put down in words how wonderful life is while you are in the world, sat on the roof and kicked off the moss, well a few of the verses well they have got me quite cross';
    'amor','Love Me Tender','Elvis Presley','Love me tender, love me sweet, never let me go, you have made my life complete, and I love you so, for my darling I love you, and I always will';
    'amor','Cant Help Falling in Love','Elvis Presley','Wise men say only fools rush in, but I cannot help falling in love with you, shall I stay, would it be a sin, if I cannot help falling in love with you';
    'amor','Unchained Melody','The Righteous Brothers','Oh my love, my darling, I have hungered for your touch, a long lonely time, time goes by so slowly and time can do so much, are you still mine?';
    'amor','When a Man Loves a Woman','Percy Sledge','When a man loves a woman, cannot keep his mind on nothing else, he would trade the world for the good thing he has found, if she is bad he cannot see it, she can do no wrong';
    'amor','You Are So Beautiful','Joe Cocker','You are so beautiful to me, you are so beautiful to me, cannot you see, you are everything I hoped for, you are everything I need, you are so beautiful to me';
    'amor','The Power of Love','Celine Dion','The whispers in the morning, of lovers sleeping tight, are rolling by like thunder now, as I look in your eyes, I hold on to your body, and feel each move you make, your voice is warm and tender';
    'amor','Because You Loved Me','Celine Dion','For all those times you stood by me, for all the truth that you made me see, for all the joy you brought to my life, for all the wrong that you made right, for every dream you made come true';
    'amor','How Deep Is Your Love','Bee Gees','I know your eyes in the morning sun, I feel you touch me in the pouring rain, and the moment that you wander far from me, I want to feel you in my arms again';
    'amor','Always','Bon Jovi','I will love you baby always, and I will be there forever and a day always, I will be there till the stars do not shine, till the heavens burst and the words do not rhyme';
    %% ================== MAESTRO - TRISTEZA (Palabras clave: Cry, Tears, Hurt, Pain, Broken) ==================
    'tristeza','Tears Dry on Their Own','Amy Winehouse','He walks away, the sun goes down, he takes the day but I am grown, and in your way in this blue shade, my tears dry on their own, I do not understand, why do I stress a man, when there are so many better things';
    'tristeza','Back to Black','Amy Winehouse','We only said goodbye with words, I died a hundred times, you go back to her and I go back to black, I loved you much, it is not enough, you love blow and I love puff';
    'tristeza','Hurt','Christina Aguilera','Seems like it was yesterday when I saw your face, you told me how proud you were but I walked away, if only I knew what I know today, I would hold you in my arms, I would take away the pain';
    'tristeza','So Sick','Ne-Yo','And I am so sick of love songs, so tired of tears, so done with wishing you were still here, said I am so sick of love songs, so sad and slow, why cannot I turn off the radio?';
    'tristeza','Unfaithful','Rihanna','I do not want to do this anymore, I do not want to be the reason why, every time I walk out the door, I see him die a little more inside, I do not want to hurt him anymore, I do not want to take away his life';
    'tristeza','Cry Me a River','Justin Timberlake','You do not have to say, what you did, I already know, I found out from him, now there is just no chance, for you and me, there will never be, and do not it make you sad about it';
    'tristeza','The Sound of Silence','Simon & Garfunkel','Hello darkness my old friend, I have come to talk with you again, because a vision softly creeping, left its seeds while I was sleeping, and the vision that was planted in my brain, still remains within the sound of silence';
    'tristeza','Everybody Hurts','R.E.M.','When the day is long, and the night, the night is yours alone, when you are sure you have had enough of this life, well hang on, do not let yourself go, because everybody cries, and everybody hurts sometimes';
    'tristeza','Nothing Compares 2 U','Sinead OConnor','It has been seven hours and fifteen days, since you took your love away, I go out every night and sleep all day, since you took your love away, since you have been gone I can do whatever I want';
    'tristeza','I Will Remember You','Sarah McLachlan','I will remember you, will you remember me? Do not let your life pass you by, weep not for the memories, I am so tired but I cannot sleep, standing on the edge of something much too deep';
    'tristeza','Goodbye My Lover','James Blunt','Goodbye my lover, goodbye my friend, you have been the one, you have been the one for me, I am a dreamer but when I wake, you cannot break my spirit, it is my dreams you take';
    'tristeza','My Heart Will Go On','Celine Dion','Love can touch us one time, and last for a lifetime, and never let go till we are gone, love was when I loved you, one true time I hold to, in my life we will always go on';
    'tristeza','Piece of My Heart','Janis Joplin','Take another little piece of my heart now baby, break it, break another little bit of my heart now darling, have a, have another little piece of my heart now baby';
    'tristeza','Without You','Mariah Carey','No I cannot forget this evening, or your face as you were leaving, but I guess that is just the way the story goes, you always smile but in your eyes your sorrow shows, yes it shows, I cannot live if living is without you';
    'tristeza','Crying','Roy Orbison','I was alright for a while, I could smile for a while, but I saw you last night, you held my hand so tight, as you stopped to say hello, oh you wished me well, you could not tell that I had been crying over you';
    %% ================== MAESTRO - MELANCOLIA (Palabras clave: Yesterday, Time, Memories, Used to, Old) ==================
    'melancolia','Summer of 69','Bryan Adams','I got my first real six-string, bought it at the five-and-dime, played it till my fingers bled, was the summer of 69, me and some guys from school, had a band and we tried real hard';
    'melancolia','Castle on the Hill','Ed Sheeran','When I was six years old I broke my leg, I was running from my brother and his friends, and tasted the sweet perfume of the mountain grass I rolled down, I was younger then, take me back to when';
    'melancolia','Memories','Maroon 5','Here is to the ones that we got, cheers to the wish you were here but you are not, cause the drinks bring back all the memories, of everything we have been through, toast to the ones here today';
    'melancolia','Yesterday','The Beatles','Yesterday, all my troubles seemed so far away, now it looks as though they are here to stay, oh I believe in yesterday, suddenly I am not half the man I used to be, there is a shadow hanging over me';
    'melancolia','7 Years','Lukas Graham','Once I was seven years old my mama told me, go make yourself some friends or you will be lonely, once I was seven years old, it was a big big world, but we thought we were bigger';
    'melancolia','Photograph','Ed Sheeran','We keep this love in a photograph, we made these memories for ourselves, where our eyes are never closing, hearts are never broken, and times are forever frozen still';
    'melancolia','In My Life','The Beatles','There are places I remember, all my life though some have changed, some forever not for better, some have gone and some remain, all these places had their moments, with lovers and friends I still can recall';
    'melancolia','These Days','Rudimental','I know you moved onto someone new, hope life is beautiful, you were the light for me to find my truth, I just wanna say, I hope you are doing okay, I hope you are happy now';
    'melancolia','Time After Time','Cyndi Lauper','Lying in my bed I hear the clock tick and think of you, caught up in circles confusion is nothing new, flashbask warm nights almost left behind, suitcase of memories time after';
    'melancolia','Wind of Change','Scorpions','I follow the Moskva, down to Gorky Park, listening to the wind of change, an August summer night, soldiers passing by, listening to the wind of change, the world is closing in, did you ever think';
    'melancolia','Dust in the Wind','Kansas','I close my eyes, only for a moment and the moment is gone, all my dreams, pass before my eyes a curiosity, dust in the wind, all they are is dust in the wind, same old song, just a drop of water in an endless sea';
    'melancolia','Dont You (Forget About Me)','Simple Minds','Dont you forget about me,dont you forget about me, will you stand above me, look my way, never love me, rain keeps falling, rain keeps falling, down down down';
    'melancolia','Bitter Sweet Symphony','The Verve','Cause it is a bittersweet symphony this life, trying to make ends meet, you are a slave to money then you die, I will take you down the only road I have ever been down, you know the one that takes you to the places';
    'melancolia','Fast Car','Tracy Chapman','You got a fast car, I want a ticket to anywhere, maybe we make a deal, maybe together we can get somewhere, anyplace is better, starting from zero got nothing to lose, maybe we will make something';
    'melancolia','Hotel California','Eagles','On a dark desert highway, cool wind in my hair, warm smell of colitas, rising up through the air, up ahead in the distance, I saw a shimmering light, my head grew heavy and my sight grew dim';

    %% ================== MAESTRO - ALEGRIA (Palabras clave: Dance, Party, Happy, Good time, Fun) ==================
    
    'alegria','Uptown Funk','Mark Ronson','This hit, that ice cold, Michelle Pfeiffer, that white gold, this one for them hood girls, them good girls straight masterpieces, styling, wyling, living it up in the city, got Chucks on with Saint Laurent';
    'alegria','Cant Stop the Feeling','Justin Timberlake','I got this feeling inside my bones, it goes electric wavy when I turn it on, all through my city, all through my home, we are flying up, no ceiling when we in our zone';
    'alegria','Happy','Pharrell Williams','It might seem crazy what I am about to say, sunshine she is here you can take a break, I am a hot air balloon that could go to space, with the air like I do not care baby by the way, because I am happy';
    'alegria','Shake It Off','Taylor Swift','But I keep cruising, cannot stop cannot stop moving, it is like I got this music in my mind saying it is gonna be alright, cause the players gonna play play play, and the haters gonna hate hate hate';
    'alegria','Dynamite','BTS','Cause I, I, I am in the stars tonight, so watch me bring the fire and set the night alight, shoes on get up in the morn, cup of milk let us rock and roll, king kong kick the drum, rolling on like a rolling stone';
    'alegria','Roar','Katy Perry','I got the eye of the tiger, a fighter, dancing through the fire, cause I am a champion and you are gonna hear me roar, louder, louder than a lion, cause I am a champion and you are gonna hear me roar';
    'alegria','Firework','Katy Perry','Baby you are a firework, come on show them what you are worth, make them go oh oh oh, as you shoot across the sky, baby you are a firework, come on let your colors burst';
    'alegria','Walking on Sunshine','Katrina and the Waves','I am walking on sunshine, whoa, and do not it feel good, hey, alright now, and do not it feel good, I used to think maybe you loved me now I know that it is true';
    'alegria','I Gotta Feeling','Black Eyed Peas','I gotta feeling, that tonight is gonna be a good night, that tonight is gonna be a good night, that tonight is gonna be a good good night, tonight is the night, let us live it up';
    'alegria','Party Rock Anthem','LMFAO','Party rock is in the house tonight, everybody just have a good time, and we will make you lose your mind, everybody just have a good time, party rock is in the house tonight, everybody just have a good time';
    'alegria','Celebration','Kool & The Gang','Celebrate good times, come on, there is a party going on right here, a celebration to last throughout the years, so bring your good times and your laughter too, we are gonna celebrate your party with you';
    'alegria','Hey Ya','OutKast','My babys do not mess around, because she loves me so, and this I know for sure, but does she really want but cannot stand to see me walk out the door, hey ya, hey ya, hey ya, hey ya';
    'alegria','Shut Up and Dance','Walk The Moon','Oh do not you dare look back, just keep your eyes on me, I said you are holding back, she said shut up and dance with me, this woman is my destiny, she said oh oh oh, shut up and dance with me';
    'alegria','Dont Stop Me Now','Queen','Do not stop me now, I am having such a good time, I am having a ball, do not stop me now, if you wanna have a good time just give me a call, do not stop me now, cause I am having a good time';
    'alegria','Good Time','Owl City','Woah-oh-oh-oh, it is always a good time, woke up on the right side of the bed, what is up with this prince song inside my head, hands up if you are down to get down tonight, cause it is always a good time';
};

%% Convertir a columnas
categorias = canciones(:,1);      % ← ESTA LINEA FALTABA
titulos    = canciones(:,2);
artistas   = canciones(:,3);
textos     = canciones(:,4);

%% Crear tabla
T = table(categorias, titulos, artistas, textos, ...
    'VariableNames', {'Categoria','Titulo','Artista','Texto'});

%% Guardar corpus
save('corpus_canciones.mat','T');

disp('Corpus de canciones guardado en corpus_canciones.mat');