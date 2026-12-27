# TabLang: regulile limbajului

## 1. Structura programului

1. definitiile de record uri
2. variabilele globale
3. functii
4. blocul `run { ... }` (obligatoriu, doar unul)

## 2. Tipuri si declaratii

- int 
- float
- string 
- bool

```
int : x, y, z;
bool : ok;
```

## 3. Record-uri, tabele

### Definirea unui tip record (doar global)

```
Record : {
    int : varsta;
    string : nume;
} Persoana;
```

### Variabile, acces la campuri

```
Persoana : p;

p := Persoana { varsta : 20, nume : "Ana" };
p.varsta := p.varsta + 1;
```

### Declarare tabela

```
make_table(nume_tip_record) nume_tabela;
```
ex:
```
make_table(Persoana) persoane;
```

## 4. Expresii si operatori

Prioritate: de la cea mai mare la cea mai mica

1. ( ) , .
2. !, -(unar) -> asociativitate: dreapta
3. *, /, %
4. +, - 
5. <, <=, >, >=
6. ==, !=
7. && 
8. || 

Atribuire: ':=' (instructiune)

Ambii operanzi au acelasi tip (fara conversii implicite)

## 5. Instructiuni

Acoladele sunt obligatorii.

```
if (x > 0) {
    Print(x);
} else {
    Print(0);
}

foreach (r in persoane) {
    Print(r.nume);
}
```

Variabila `r` din `foreach` este declarata implicit si exista doar in corpul buclei.

### Functii predefinite

```
Print(expr);
Show(table);
```

## 6. Functii

Se definesc doar global.

```
fnc suma(x->int, y->int) : int
{
    int : s;
    s := x + y;
    return s;
}
```

Apel: `x := suma(1, 2);`
Functiile pot sa nu aibe parametri si pot sa nu returneze nimic (sa fie void)

## 7. Operatii pe tabele

Conditia `where` este optionala si e de tipul `bool`. In conditii si in `update`, campurile se scriu direct (`varsta`) si ascund variabilele cu acelasi nume.

### insert

```
insert nume_tabel : variabila_record;
```
variabila_record trebuie sa existe deja intr-o variabila.
ex:
```
insert persoane : p;

```

### update

```
 update nume_tabel : nume_camp, valoare_noua [where conditie];
```

```
update persoane : varsta, varsta + 1;
update persoane : varsta, 18, nume, "X" where varsta < 18;
```

### delete

```
delete nume_tabel [where conditie];
delete nume_tabel : nr_linie; 
```
ex:
```
delete persoane;
delete persoane where varsta < 18;
delete persoane : 2;
```
Liniile se numeroteaza de la 1.

### select

```
 select nume_tabel : camp1, camp2 [where conditie];
```
ex:
```
select persoane : nume, varsta where varsta > 18;
```

Rezultatul poate fi atribuit unei tabele compatibile (aceleasi campuri, cu aceleasi tipuri, in aceeasi ordine):

```
rezultat := select persoane : nume where varsta > 18;
```
Atribuire pentru tabele: :=

## 8. Constrangeri si erori

- Lipsa blocului `run` este eroare.
- În functii si în `run`, toate declaratiile sunt grupate la început.
- În blocurile `if` si `foreach` nu se declara variabile.
- Record-urile se definesc doar global.
- Functiile nu pot fi definite în alte functii.
- Identificatorii se declara înainte de folosire si nu se redeclara în acelasi scope.
- Conditiile din `if` si `where` au tipul `bool`.
- Tipurile din atribuiri, `insert` si apeluri trebuie sa corespunda.
- Mesajele de eroare indica linia si identificatorul sau campul implicat.
- La finalul fiecarei instructiuni trebuie pus `;` (nu si blocurile if, foreach, fnc, run).

## 9. Exemplu complet

```
Record : {
    int : varsta;
    string : nume;
} Persoana;

Record : {
    string : nume;
} Nume;

fnc major(v->int) : bool
{
    return v >= 18;
}

run
{
    Persoana : p;
    make_table(Persoana) persoane;
    make_table(Nume) rezultat;

    p := Persoana { varsta : 20, nume : "Ana" };
    insert persoane : p;

    if (major(p.varsta)) {
        Print(p.nume);
    }

    rezultat := select persoane : nume where varsta > 18;
    Show(rezultat);
}
```