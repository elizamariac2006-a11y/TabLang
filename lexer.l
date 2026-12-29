%{
#include <iostream>
#include <string>
#include "parser.tab.h"
%}

%option noyywrap
%option yylineno

%%

"Record" { return T_RECORD; }
"make_table" { return T_MAKE_TABLE; }
"int" { return T_INT; }
"float" { return T_FLOAT; }
"string" { return T_STRING; }
"bool" { return T_BOOL; }
"void" { return T_VOID; }
"run" { return T_RUN; }
"fnc" { return T_FNC; }
"return" { return T_RETURN; }
"if" { return T_IF; }
"else" { return T_ELSE; }
"foreach" { return T_FOREACH; }
"in" { return T_IN; }
"Print" { return T_PRINT; }
"Show" { return T_SHOW; }
"insert" { return T_INSERT; }
"update" { return T_UPDATE; }
"delete" { return T_DELETE; }
"select" { return T_SELECT; }
"where" { return T_WHERE; }


"true" { return BOOL_VAL;}
"false" { return BOOL_VAL;}

":=" { return ASSIGN; }
"->" { return ARROW; }
"==" { return EQ; }
"!=" { return NEQ; }
"<=" { return LE; }
">=" { return GE; }
"&&" { return AND; }
"||" { return OR; }

[0-9]+\.[0-9]+ { return FLOAT_VAL; }
[0-9]+ { return INT_VAL; }
\"([^\"\\\n]|\\.)*\" { return STRING_VAL; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

[ \t\r\n]+ { }

. { return yytext[0]; }

%%
