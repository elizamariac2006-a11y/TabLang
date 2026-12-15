## 1. declarare variabile
 tipuri: int, boolean, string, float

 boolean : x, y, z;

## 2. tabela
 make_table(Record) nume_tabela;
 
 definirea unei inregistrari:
 Record: {
    int : varsta;
    string : nume;
    ...
 }nume_record;

## 3. operatori
 atribuire :=
 celelalte sunt la fel ca in c++
 prioritatea lor la fel ca in c++

## 4. functii
 fnc nume_functie (x->int, y->boolean) : int
 {
    ...
 }
 main-ul este run(){...}

 ## operatii pe tabele

 insert nume_tabel : record;
 update nume_tabel : nume_camp, valoare_noua;
 delete nume_tabel;
 delete nume_tabel : 2; // pentru a sterge o inregistrare
 select nume_tabel : camp1, camp2;
 (x::= select ...;) 

 ## functii predefinite
 Print(expr);
 Show(table);

 ## erori/constrangeri:
 run{} lipsa => eroare
 declaratiile variabilelor - la inceput
 initializarea REcord -> in afara functiilor