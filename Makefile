CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -Wno-unused-function
BISON = bison
FLEX = flex

TARGET = tablang
PARSER_Y = parser.y
LEXER_L = lexer.l
MAIN = main.cpp

BISON_C = parser.tab.c
BISON_H = parser.tab.h
FLEX_C = lex.yy.c

all: $(TARGET)

$(BISON_C) $(BISON_H): $(PARSER_Y)
	$(BISON) -d -v -Wcounterexamples -o $(BISON_C) $(PARSER_Y)

$(FLEX_C): $(LEXER_L) $(BISON_H)
	$(FLEX) -o $(FLEX_C) $(LEXER_L)

$(TARGET): $(BISON_C) $(FLEX_C) $(MAIN)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(BISON_C) $(FLEX_C) $(MAIN)

clean:
	rm -f $(TARGET) $(BISON_C) $(BISON_H) $(FLEX_C) parser.output

.PHONY: all clean