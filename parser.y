%{
#include <iostream>
#include <cstdio>

extern int yylex();
extern int yylineno;
void yyerror(const char* s);
%}

%token T_RECORD T_MAKE_TABLE
%token T_INT T_FLOAT T_STRING T_BOOL
%token T_RUN T_FNC T_RETURN
%token T_IF T_ELSE T_FOREACH T_IN
%token T_PRINT T_SHOW
%token T_INSERT T_UPDATE T_DELETE T_SELECT T_WHERE
%token ASSIGN ARROW EQ NEQ LE GE AND OR
%token INT_VAL FLOAT_VAL STRING_VAL BOOL_VAL ID

%start program

%%

program
    : record_list global_decl_list func_list run_block
    ;

record_list
    : 
    | record_list record_def
    ;

record_def
    : T_RECORD ':' '{' field_decl_list '}' ID ';'
    ;

field_decl_list
    : field_decl
    | field_decl_list field_decl
    ;

field_decl 
    : base_type ':' id_list ';'
    ;

base_type
    : T_INT
    | T_FLOAT
    | T_STRING
    | T_BOOL
    ;

type 
    : base_type
    | ID
    ;

id_list
    : ID
    | id_list ',' ID
    ;

global_decl_list
    :
    | global_decl_list decl
    ;

decl 
    : type ':' id_list ';'
    | table_decl
    ;

table_decl
    : T_MAKE_TABLE '(' ID ')' ID ';'
    ;

func_list
    :
    | func_list func_def
    ;

func_def
    : T_FNC ID '(' ')' '{' block_body '}'
    ;

run_block
    : T_RUN '{' block_body '}'
    ;

block_body
    : decl block_body
    | stmt_list
    ;

stmt_list
    :
    | stmt stmt_list
    ;
    
stmt
    : ID ASSIGN expr ';'
    ;

record_literal
    : ID '{' field_init_list '}'
    ;

field_init_list
    : field_init
    | field_init_list ',' field_init
    ;

field_init
    : ID ':' expr
    ;

expr 
    : INT_VAL
    | FLOAT_VAL
    | STRING_VAL
    | BOOL_VAL
    | ID
    | record_literal
    ;

%%

void yyerror(const char* s){
    std::cerr << "Syntax error at line " << yylineno << ':' << s << '\n';
}
