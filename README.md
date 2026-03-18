README - Task 1: Numbers
În această rezolvare, am implementat o funcție în Assembly care filtrează un șir de numere întregi, 
eliminând mai întâi valorile impare, apoi pe cele care sunt puteri ale lui 2. Am parcurs lista sursă element cu element și 
am verificat fiecare valoare: dacă era pară și nu o putere a lui 2, am copiat-o într-un alt array. 
Pentru verificarea puterilor lui 2, am folosit o operație logică cu AND între număr și numărul său minus unu. 
Rezultatul final este scris într-un array separat, împreună cu lungimea sa, fără a modifica lista originală.

README - Task 2: Events (Subtask 1)
În acest subtask, am implementat o funcție în Assembly care verifică validitatea unor evenimente pe baza datei (zi, lună și an). 
Am parcurs fiecare eveniment și am salvat în câmpul valid valoarea 1 dacă data era corectă și 0 în caz contrar.
Am verificat întâi dacă anul era între 1990 și 2030, apoi dacă luna era între 1 și 12. 
Apoi, în funcție de lună, am stabilit care e ultima zi validă și am comparat ziua din eveniment cu aceasta. 
Evenimentele invalide sunt marcate corespunzător pentru a putea fi filtrate sau sortate ulterior.

README - Task 2: Events (Subtask 2)
În al doilea subtask, am sortat evenimentele folosind bubble sort. 
Am implementat comparații succesive între perechi de evenimente, având prioritate întâi evenimentele valide față de cele invalide.
Dacă ambele evenimente erau valide, le-am comparat cronologic: întâi anul, apoi luna, ziua și, dacă era nevoie,
am folosit strcmp pentru a sorta alfabetic după nume. 
Când am detectat un eveniment care trebuia mutat, am folosit un buffer temporar pe stivă pentru a face schimbul între cele două structuri.
La final, am obținut o listă sortată corect după toate criteriile specificate.

README - Task 3: Base64 Encoder
În acest task, am implementat o funcție în Assembly care codifică un șir de caractere într-un format Base64.
Funcția primește un șir de intrare și îl convertește în patru caractere Base64 pentru fiecare bloc de trei octeți din șirul original.
Am folosit un tabel predefinit care conține toate caracterele necesare pentru codificare:
litere mari, litere mici, cifre și semnul + și / pentru a completa setul Base64.

Pentru fiecare grup de 3 octeți, am construit un cuvânt de 24 de biți și am extras câte 6 biți pentru a obține valoarea fiecărui caracter Base64\
La final, am scris rezultatul într-un buffer de ieșire și am returnat lungimea șirului codificat.
De asemenea, am gestionat corect padding-ul pentru cazurile în care lungimea șirului de intrare nu era un multiplu de 3. 
Funcția returnează lungimea șirului codificat, care este actualizată în variabila destinată acestui scop.

