%{
#include <iostream>
#include <cstdio>

extern int yylex();
extern int yylineno;
void yyerror(const char* s);
%}

%token T_RECORD T_MAKE_TABLE
%token T_INT T_FLOAT T_STRING T_BOOL T_VOID
%token T_RUN T_FNC T_RETURN
%token T_IF T_ELSE T_FOREACH T_IN
%token T_PRINT T_SHOW
%token T_INSERT T_UPDATE T_DELETE T_SELECT T_WHERE
%token ASSIGN ARROW EQ NEQ LE GE AND OR
%token INT_VAL FLOAT_VAL STRING_VAL BOOL_VAL ID

%left OR
%left AND
%left EQ NEQ
%nonassoc '<' LE '>' GE
%left '+' '-'
%left '*' '/' '%'
%right '!' UMINUS
%left '.'

%start program

%%

program
    : record_list global_decl_list func_list run_block
    ;

record_list
    : 
    | record_list definire_record
    ;

definire_record
    : T_RECORD ':' '{' camp_record_list '}' ID ';'
    ;

camp_record_list
    : camp_record
    | camp_record_list camp_record
    ;

camp_record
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
    : T_FNC ID '(' opt_param_list ')' opt_return_type '{' block_body '}'
    ;

opt_return_type
    :
    | ':' return_type
    ;
    
opt_param_list
    :
    | param_list
    ;

param_list
    : param
    | param_list ',' param
    ;

param
    : ID ARROW type
    ;

return_type
    : type
    | T_VOID
    ;

run_block
    : T_RUN '{' block_body '}'
    ;

block_body
    : decl_list
    | decl_list stmt_list
    ;

decl_list
    : 
    | decl_list decl
    ;
    
stmt_list
    : stmt
    | stmt_list stmt
    ;
    
stmt
    : lvalue ASSIGN assignment_possibilities ';'
    | select_query ';'
    | ID '(' arg_list ')' ';'
    | T_RETURN ';'
    | T_RETURN expr ';'
    | T_PRINT '(' expr ')' ';'
    | T_SHOW '(' ID ')' ';'
    | if_stmt 
    | T_FOREACH ID T_IN ID '{' stmt_list '}'
    | T_INSERT ID ':' expr ';'
    | T_DELETE ID where_clause ';'
    | T_DELETE ID ':' INT_VAL ';'
    | T_UPDATE ID ':' update_assignments where_clause ';'
    ;

assignment_possibilities 
    : expr
    | select_query ';'
    ;

if_stmt
    : T_IF '(' expr ')' '{' stmt_list '}' else_option
    ;

else_option
    :
    | T_ELSE '{' stmt_list '}'
    | T_ELSE if_stmt
    ;

where_clause
    :
    | T_WHERE expr
    ;

select_query
    : T_SELECT ID ':' select_fields where_clause
    ;

select_fields 
    : ID
    | select_fields ',' ID
    ;

update_assignments
    : update_pair
    | update_assignments ',' update_pair
    ;

update_pair 
    : ID ',' expr
    ;

arg_list
    :
    | arg_nonempty
    ;

arg_nonempty
    : expr
    | arg_nonempty ',' expr
    ;

lvalue
    : ID
    | lvalue '.' ID
    ;

record_literal
    : ID '{' camp_init_list '}'
    ;

camp_init_list
    : camp_init
    | camp_init_list ',' camp_init
    ;

camp_init
    : ID ':' expr
    ;

expr 
    : INT_VAL
    | FLOAT_VAL
    | STRING_VAL
    | BOOL_VAL
    | lvalue
    | record_literal
    | ID '(' arg_list ')'
    | '(' expr ')'
    | '-' expr %prec UMINUS
    | '!' expr
    | expr '*' expr
    | expr '/' expr
    | expr '%' expr
    | expr '+' expr
    | expr '-' expr
    | expr '<' expr
    | expr LE expr
    | expr '>' expr
    | expr GE expr
    | expr EQ expr
    | expr NEQ expr
    | expr AND expr
    | expr OR expr
    ;

%%

void yyerror(const char* s){
    std::cerr << "Syntax error at line " << yylineno << ':' << s << '\n';
}
