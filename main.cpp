#include <iostream>
#include <cstdio>

extern int yyparse();
extern FILE* yyin;

int main(int argc, char** argv){
    if(argc > 1){
        yyin = fopen(argv[1], "r");
        if(!yyin){
            std::cerr << "Cannot open file: " << argv[1] << '\n';
            return 1;
        }
    }

    int result = yyparse();
    if(result == 0){
        std:: cout << "Program is syntactically valid." << '\n';
    }

    if(yyin && yyin != stdin){
        fclose(yyin);
    }

    return result;
}
